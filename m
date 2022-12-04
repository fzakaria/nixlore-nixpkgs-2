From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake: 2.3.1 -> 2.4.0
Date: Sun, 04 Dec 2022 15:52:03 +0000
Message-ID: <203923.rc1038991960@nixpkgs.nixlore.dev>
In-Reply-To: <203923.patch.7b19557a8db8@nixpkgs.nixlore.dev>
References: <203923@nixpkgs.nixlore.dev> <203923.patch.7b19557a8db8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203923#discussion_r1038991960
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/snowflake/default.nix b/pkgs/tools/networking/snowflake/default.nix
> @@ -1,20 +1,26 @@
> [...]
> -    sha256 = "sha256-4/ZTLyST73krOL87am28TM+1mktchpoCSaASMqQl5e8=";
> +    sha256 = "sha256-DR1H5ncFPHZWQAwOZKkfRrjwfzhirSzwtvKesaRmqcA=";
>    };
>  
> -  vendorSha256 = "sha256-a2Ng+D1I0v5odChM6XVVnNwea/0SOTOmdm2dqKaSU3s=";
> +  vendorHash = "sha256-66GqvwHPkMii5oXZV36ayYYkW1oaq5qTjkEA5BeS/5U=";
> +
> +  ldflags = [ "-s" "-w" ];

```suggestion
```
That's fair but it's not agreed upon across nixpkgs so we have to keep consistency.

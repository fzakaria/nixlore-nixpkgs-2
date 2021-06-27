From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exfatprogs: init at 1.1.2
Date: Sun, 27 Jun 2021 16:05:34 +0000
Message-ID: <128314.rc659342875@nixpkgs.nixlore.dev>
In-Reply-To: <128314.patch.a2292607a632@nixpkgs.nixlore.dev>
References: <128314@nixpkgs.nixlore.dev> <128314.patch.a2292607a632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128314#discussion_r659342875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/exfatprogs/default.nix b/pkgs/tools/filesystems/exfatprogs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = pname;
> +    repo   = pname;
> +    rev    = version;
> +    sha256 = "19pbybgbfnvjb3n944ihrn1r8ch4dm8dr0d44d6w7p63dcp372xy";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config autoconf automake libtool file ];

```suggestion
  nativeBuildInputs = [ pkg-config autoreconfHook file ];
```
Would also replace the preConfugure change.

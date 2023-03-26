From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_sunlight: init at 6.1.21
Date: Sun, 26 Mar 2023 09:37:52 +0000
Message-ID: <221129.rc1148516766@nixpkgs.nixlore.dev>
In-Reply-To: <221129.rc1148446760@nixpkgs.nixlore.dev>
References: <221129@nixpkgs.nixlore.dev> <221129.rc1148446760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221129#discussion_r1148516766
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/sunlight-kernels.nix b/pkgs/os-specific/linux/kernel/sunlight-kernels.nix
> @@ -0,0 +1,70 @@
> [...]
> +      HZ = freeform "833";
> +      HZ_833 = yes;
> +      HZ_1000 = no;
> +
> +      SCHEDSTATS = lib.mkOverride 60 yes;
> +    };
> +
> +    extraMeta = {

I don't have a homepage or website at the moment. I am also working on this aspect.

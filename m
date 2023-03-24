From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_sunlight: init at 6.1.21
Date: Fri, 24 Mar 2023 06:37:08 +0000
Message-ID: <221129.rc1147173244@nixpkgs.nixlore.dev>
In-Reply-To: <221129.rc1147155312@nixpkgs.nixlore.dev>
References: <221129@nixpkgs.nixlore.dev> <221129.rc1147155312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221129#discussion_r1147173244
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/sunlight-kernels.nix b/pkgs/os-specific/linux/kernel/sunlight-kernels.nix
> @@ -0,0 +1,70 @@
> [...]
> +      HZ_1000 = no;
> +
> +      SCHEDSTATS = lib.mkOverride 60 yes;
> +    };
> +
> +    extraMeta = {
> +      branch = lib.versions.majorMinor version;
> +      maintainers = with lib.maintainers; [ ionutnechita ];

in this case is necessary to add my name on maintainer-list.nix

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_sunlight: init at 6.1.21
Date: Wed, 22 Mar 2023 18:18:55 +0000
Message-ID: <221129.rc1145237582@nixpkgs.nixlore.dev>
In-Reply-To: <221129.patch.7380f2c3ce14@nixpkgs.nixlore.dev>
References: <221129@nixpkgs.nixlore.dev> <221129.patch.7380f2c3ce14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221129#discussion_r1145237582
X-GitHub-Login: Atemu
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
> +      maintainers = with lib.maintainers; [ fortuneteller2k lovesegfault atemu ];

Please remove us xanmod maintainers and add yourself.

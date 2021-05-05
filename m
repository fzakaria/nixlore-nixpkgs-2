From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] segger-jlink: init at 7.20
Date: Wed, 05 May 2021 00:16:28 +0000
Message-ID: <121601.rc626187890@nixpkgs.nixlore.dev>
In-Reply-To: <121601.patch.565445ecb7c0@nixpkgs.nixlore.dev>
References: <121601@nixpkgs.nixlore.dev> <121601.patch.565445ecb7c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121601#discussion_r626187890
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +      nixpkgs.config.allowUnfree = true;
> +      nixpkgs.config.segger-jlink.acceptLicense = true;
> +
> +    config.nix:
> +      allowUnfree = true;
> +      segger-jlink.acceptLicense = true;
> +
> +    [1]: https://www.segger.com/downloads/jlink/JLink_Linux_V720_x86_64.tgz

minor nitpick, but filling in ${system} here could facilitate them having different terms for different systems
and avoid minor confusion for non-x86_64 users

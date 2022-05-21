From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stash: init at 0.15.0
Date: Sat, 21 May 2022 21:21:03 +0000
Message-ID: <173799.rc878762196@nixpkgs.nixlore.dev>
In-Reply-To: <173799.patch.cddac052378d@nixpkgs.nixlore.dev>
References: <173799@nixpkgs.nixlore.dev> <173799.patch.cddac052378d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173799#discussion_r878762196
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash.nix b/nixos/modules/services/misc/stash.nix
> @@ -0,0 +1,134 @@
> [...]
> +      type = types.path;
> +      default = "/var/lib/stash";
> +      description = "Path where to store data files.";
> +    };
> +
> +    ffmpegPkg = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.ffmpeg;

What alternative ffmpeg would you want to pass in here?

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwirediff: init at unstable-2022-01-15
Date: Tue, 07 Mar 2023 13:35:39 +0000
Message-ID: <216364.rc1127866772@nixpkgs.nixlore.dev>
In-Reply-To: <216364.patch.9187436acaf2@nixpkgs.nixlore.dev>
References: <216364@nixpkgs.nixlore.dev> <216364.patch.9187436acaf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216364#discussion_r1127866772
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/qtwirediff/default.nix b/pkgs/applications/networking/sniffers/qtwirediff/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, qtwayland
> +, wrapQtAppsHook
> +}:
> +
> +
> +stdenv.mkDerivation {
> +  pname = "qtwirediff";
> +  version = "unstable-2022-01-15";

It seems upstream has moved forward and is using Qt 6, do you think it would make sense to upgrade it?

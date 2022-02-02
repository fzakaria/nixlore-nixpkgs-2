From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Wed, 02 Feb 2022 21:10:10 +0000
Message-ID: <131891.rc798014823@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc748920438@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc748920438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r798014823
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-application/default.nix b/pkgs/build-support/make-darwin-application/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +}:
> +
> +let
> +  plist = {
> +    "CFBundleDevelopmentRegion" = "English";
> +    "CFBundleExecutable" = name;
> +    "CFBundleIconFile" = "${name}.icns";
> +    "CFBundleIdentifier" = "${name}-id";

Agreed.  Fixed.

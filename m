From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: add darwin support
Date: Wed, 28 Dec 2022 09:43:19 +0000
Message-ID: <208061.rc1058201796@nixpkgs.nixlore.dev>
In-Reply-To: <208061.patch.cfe303f7a4e7@nixpkgs.nixlore.dev>
References: <208061@nixpkgs.nixlore.dev> <208061.patch.cfe303f7a4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208061#discussion_r1058201796
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/bsnes/ares/default.nix b/pkgs/applications/emulators/bsnes/ares/default.nix
> @@ -31,45 +34,58 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      ./000-dont-rebuild-on-install.patch
>      ./001-fix-ruby.patch
> +    ./002-sips-to-png2icns.patch

I read that sips has been included in sdk 10.3, so we should have it available in 11.0. Is it missing? If so, maybe it's an issue to raise.

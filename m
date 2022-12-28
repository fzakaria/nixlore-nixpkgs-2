From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: add darwin support
Date: Wed, 28 Dec 2022 10:00:02 +0000
Message-ID: <208061.rc1058223901@nixpkgs.nixlore.dev>
In-Reply-To: <208061.rc1058201796@nixpkgs.nixlore.dev>
References: <208061@nixpkgs.nixlore.dev> <208061.rc1058201796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208061#discussion_r1058223901
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/bsnes/ares/default.nix b/pkgs/applications/emulators/bsnes/ares/default.nix
> @@ -31,45 +34,58 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      ./000-dont-rebuild-on-install.patch
>      ./001-fix-ruby.patch
> +    ./002-sips-to-png2icns.patch

In the meantime, I guess sips comes with macOS itself, not with the SDK.

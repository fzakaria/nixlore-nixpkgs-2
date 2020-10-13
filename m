From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasystray: ayatana appindicators instead of libappindicator
Date: Tue, 13 Oct 2020 13:39:51 +0000
Message-ID: <100414.rc503960036@nixpkgs.nixlore.dev>
In-Reply-To: <100414.patch.8d8cd8908b58@nixpkgs.nixlore.dev>
References: <100414@nixpkgs.nixlore.dev> <100414.patch.8d8cd8908b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100414#discussion_r503960036
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/pasystray/default.nix b/pkgs/tools/audio/pasystray/default.nix
> @@ -17,12 +17,17 @@ stdenv.mkDerivation rec {
>    patches = [
>      # https://github.com/christophgysin/pasystray/issues/90#issuecomment-306190701
>      ./fix-wayland.patch
> +
> +    (fetchpatch {

please comment that it allows us to replace `libappindicator` with `libayanata-appindicator`

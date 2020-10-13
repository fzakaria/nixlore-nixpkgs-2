From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasystray: ayatana appindicators instead of libappindicator
Date: Tue, 13 Oct 2020 15:06:56 +0000
Message-ID: <100414.rc504029752@nixpkgs.nixlore.dev>
In-Reply-To: <100414.rc503960036@nixpkgs.nixlore.dev>
References: <100414@nixpkgs.nixlore.dev> <100414.rc503960036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100414#discussion_r504029752
X-GitHub-Login: NickHu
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

Done!

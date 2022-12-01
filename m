From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] springLobby: 0.270 -> 0.273
Date: Thu, 01 Dec 2022 11:45:29 +0000
Message-ID: <202776.rc1037012720@nixpkgs.nixlore.dev>
In-Reply-To: <202776.rc1036997561@nixpkgs.nixlore.dev>
References: <202776@nixpkgs.nixlore.dev> <202776.rc1036997561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202776#discussion_r1037012720
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/spring/springlobby.nix b/pkgs/games/spring/springlobby.nix
> @@ -54,10 +54,6 @@ stdenv.mkDerivation rec {
>    patches = [
>      ./revert_58b423e.patch # Allows springLobby to continue using system installed spring until #707 is fixed
>      ./fix-certs.patch
> -    (fetchpatch {

Done.

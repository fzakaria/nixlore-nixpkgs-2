From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] springLobby: 0.270 -> 0.273
Date: Thu, 01 Dec 2022 11:27:32 +0000
Message-ID: <202776.rc1036997561@nixpkgs.nixlore.dev>
In-Reply-To: <202776.patch.16b756939be7@nixpkgs.nixlore.dev>
References: <202776@nixpkgs.nixlore.dev> <202776.patch.16b756939be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202776#discussion_r1036997561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/spring/springlobby.nix b/pkgs/games/spring/springlobby.nix
> @@ -54,10 +54,6 @@ stdenv.mkDerivation rec {
>    patches = [
>      ./revert_58b423e.patch # Allows springLobby to continue using system installed spring until #707 is fixed
>      ./fix-certs.patch
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.

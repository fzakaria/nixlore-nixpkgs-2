From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsystemtap: 4.6 -> 5.0
Date: Thu, 28 Oct 2021 14:41:16 +0000
Message-ID: <143389.rc738464703@nixpkgs.nixlore.dev>
In-Reply-To: <143389.patch.0e5bf23322c5@nixpkgs.nixlore.dev>
References: <143389@nixpkgs.nixlore.dev> <143389.patch.0e5bf23322c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143389#discussion_r738464703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsystemtap/default.nix b/pkgs/development/libraries/libsystemtap/default.nix
> @@ -2,12 +2,12 @@
> [...]
>  stdenv.mkDerivation {
>    pname = "libsystemtap";
> -  version = "3.2";
> +  version = "4.5";
>  
>    src = fetchgit {
>      url = "git://sourceware.org/git/systemtap.git";
>      rev = "4051c70c9318c837981384cbb23f3e9eb1bd0892";

Also this needs updating.

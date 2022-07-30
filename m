From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2-unwrapped: unstable-2022-05-04 -> unstable-2022-05-25
Date: Sat, 30 Jul 2022 17:34:14 +0000
Message-ID: <174466.rc933861151@nixpkgs.nixlore.dev>
In-Reply-To: <174466.rc933359820@nixpkgs.nixlore.dev>
References: <174466@nixpkgs.nixlore.dev> <174466.rc933359820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174466#discussion_r933861151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom/v2.nix b/pkgs/development/compilers/open-watcom/v2.nix
> @@ -12,14 +12,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "open-watcom-v2";

Then this requires more changes but overwriting name with something that is not constructed from pname+version is a bit ugly.

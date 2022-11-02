From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: 2.0.20 -> 2.0.21
Date: Wed, 02 Nov 2022 23:12:55 +0000
Message-ID: <198465.rc1012373042@nixpkgs.nixlore.dev>
In-Reply-To: <198465.rc1012367742@nixpkgs.nixlore.dev>
References: <198465@nixpkgs.nixlore.dev> <198465.rc1012367742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198465#discussion_r1012373042
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
> @@ -59,20 +60,21 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "uwsgi";
> -  version = "2.0.20";
> +  version = "2.0.21";
>  
> -  src = fetchurl {

indeed. fixed

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mkgmap:_4565_=E2=86=92_4600?=
Date: Sat, 30 Jan 2021 01:40:43 +0000
Message-ID: <111182.rc567176928@nixpkgs.nixlore.dev>
In-Reply-To: <111182.rc567088320@nixpkgs.nixlore.dev>
References: <111182@nixpkgs.nixlore.dev> <111182.rc567088320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111182#discussion_r567176928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mkgmap/default.nix b/pkgs/applications/misc/mkgmap/default.nix
> @@ -9,34 +9,27 @@
> [...]
> -  inherit version;
> +  version = "4600";
>  
> -  src = fetchsvn {
> -    inherit sha256;
> -    url = "https://svn.mkgmap.org.uk/mkgmap/mkgmap/trunk";
> -    rev = version;
> +  src = fetchurl {

with fetchzip you do not need to manually uncrompress the files.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mkgmap:_4565_=E2=86=92_4600?=
Date: Fri, 29 Jan 2021 20:55:16 +0000
Message-ID: <111182.rc567088365@nixpkgs.nixlore.dev>
In-Reply-To: <111182.patch.4547017e9170@nixpkgs.nixlore.dev>
References: <111182@nixpkgs.nixlore.dev> <111182.patch.4547017e9170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111182#discussion_r567088365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mkgmap/splitter/default.nix b/pkgs/applications/misc/mkgmap/splitter/default.nix
> @@ -1,41 +1,37 @@
> [...]
> -  inherit version;
> +  version = "597";
>  
> -  src = fetchsvn {
> -    inherit sha256;
> -    url = "https://svn.mkgmap.org.uk/mkgmap/splitter/trunk";
> -    rev = version;
> +  src = fetchurl {

I think we should use fetchzip here.

From: "armeenm" <armeenm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpdf: 4.03 -> 4.04
Date: Wed, 04 May 2022 22:20:56 +0000
Message-ID: <170179.rc865431379@nixpkgs.nixlore.dev>
In-Reply-To: <170179.rc865185533@nixpkgs.nixlore.dev>
References: <170179@nixpkgs.nixlore.dev> <170179.rc865185533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170179#discussion_r865431379
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xpdf/default.nix b/pkgs/applications/misc/xpdf/default.nix
> @@ -12,11 +12,11 @@ assert enablePrinting -> cups != null;
> [...]
>    pname = "xpdf";
> -  version = "4.03";
> +  version = "4.04";
>  
>    src = fetchzip {
>      url = "https://dl.xpdfreader.com/xpdf-${version}.tar.gz";
> -    sha256 = "09yhvmh1vxjy763nnmawynygp5bh3j4i8ixqja64j11676yl77n6";
> +    hash = "sha256-ujH9KDwFRjPIKwdMg79Mab9BfA2HooY5+2PESUgnGDY=";

From looking at most of the loop related vulnerabilities surrounding xpdf, there appears to be planning for fixes to these in [xpdf 5](https://forum.xpdfreader.com/viewtopic.php?f=3&t=41263).

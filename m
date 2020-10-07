From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Make build against libupnp 1.14 ok
Date: Wed, 07 Oct 2020 08:02:20 +0000
Message-ID: <99899.rc500814138@nixpkgs.nixlore.dev>
In-Reply-To: <99899.patch.98e5369bafac@nixpkgs.nixlore.dev>
References: <99899@nixpkgs.nixlore.dev> <99899.patch.98e5369bafac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99899#discussion_r500814138
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gmrender-resurrect/default.nix b/pkgs/tools/networking/gmrender-resurrect/default.nix
> @@ -19,6 +19,14 @@ in
>        sha256 = "14i5jrry6qiap5l2x2jqj7arymllajl3wgnk29ccvr8d45zp4jn1";
>      };
>  
> +    patches = [
> +      (fetchpatch {

Usually it would be nice to add a short one-line comment that explains why the patch is necessary (`# libupnp 1.14 compatiblility`) and maybe links the upstream PR. That's not important enough to block this PR here, since the purpose is obvious enough. Still, for next time :)

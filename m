From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Make build against libupnp 1.14 ok
Date: Tue, 06 Oct 2020 21:25:29 +0000
Message-ID: <99899.rc500605123@nixpkgs.nixlore.dev>
In-Reply-To: <99899.rc500592089@nixpkgs.nixlore.dev>
References: <99899@nixpkgs.nixlore.dev> <99899.rc500592089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99899#discussion_r500605123
X-GitHub-Login: ardumont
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
> +        url = "https://patch-diff.githubusercontent.com/raw/hzeller/gmrender-resurrect/pull/214.patch";

ack, thanks.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacc: 1.02 -> 1.03
Date: Thu, 04 Feb 2021 11:06:41 +0000
Message-ID: <111888.rc570137083@nixpkgs.nixlore.dev>
In-Reply-To: <111888.rc570105468@nixpkgs.nixlore.dev>
References: <111888@nixpkgs.nixlore.dev> <111888.rc570105468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111888#discussion_r570137083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gopher/sacc/default.nix b/pkgs/applications/networking/gopher/sacc/default.nix
> @@ -23,7 +24,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "A terminal gopher client";
> -    homepage = "gopher://bitreich.org/1/scm/sacc";
> +    homepage = "https://proxy.vulpes.one/gopher/bitreich.org/1/scm/sacc";

```suggestion
    homepage = "https://gopher.floodgap.com/gopher/gw?a=gopher%3A%2F%2Fbitreich.org%2F1%2Fscm%2Fsacc";
```

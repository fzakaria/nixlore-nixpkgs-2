From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.12.6 -> 4.13.0
Date: Tue, 17 Nov 2020 21:08:18 +0000
Message-ID: <99059.rc525525407@nixpkgs.nixlore.dev>
In-Reply-To: <99059.patch.60425b0f13af@nixpkgs.nixlore.dev>
References: <99059@nixpkgs.nixlore.dev> <99059.patch.60425b0f13af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99059#discussion_r525525407
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -42,11 +43,11 @@ with stdenv.lib;
>  
>  stdenv.mkDerivation rec {
>    pname = "samba";
> -  version = "4.12.6";
> +  version = "4.13.0";

```suggestion
  version = "4.13.2";
```

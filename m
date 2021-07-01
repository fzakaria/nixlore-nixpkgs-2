From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] change various expressions to use pname and version
Date: Thu, 01 Jul 2021 05:26:59 +0000
Message-ID: <128843.rc661984836@nixpkgs.nixlore.dev>
In-Reply-To: <128843.patch.5ec78c03ce0e@nixpkgs.nixlore.dev>
References: <128843@nixpkgs.nixlore.dev> <128843.patch.5ec78c03ce0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128843#discussion_r661984836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/funnelweb/default.nix b/pkgs/development/tools/literate-programming/funnelweb/default.nix
> @@ -2,7 +2,9 @@
>  
>  stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```

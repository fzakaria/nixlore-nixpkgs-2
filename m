From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hashlink: add x86_64-darwin compatibility
Date: Thu, 29 Sep 2022 21:57:44 +0000
Message-ID: <193580.rc984053647@nixpkgs.nixlore.dev>
In-Reply-To: <193580.patch.1dba30800f9c@nixpkgs.nixlore.dev>
References: <193580@nixpkgs.nixlore.dev> <193580.patch.1dba30800f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193580#discussion_r984053647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hashlink/default.nix b/pkgs/development/interpreters/hashlink/default.nix
> @@ -12,12 +12,13 @@
> [...]
> +, getconf
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "hashlink";
>    version = "1.12";
> -
> +

```suggestion

```

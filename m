From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cloudsmith-cli: 0.32.0 -> 0.35.2
Date: Tue, 24 Jan 2023 20:32:51 +0000
Message-ID: <212456.rc1085892605@nixpkgs.nixlore.dev>
In-Reply-To: <212456.patch.5a80f1da5787@nixpkgs.nixlore.dev>
References: <212456@nixpkgs.nixlore.dev> <212456.patch.5a80f1da5787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212456#discussion_r1085892605
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloudsmith-api/default.nix b/pkgs/development/python-modules/cloudsmith-api/default.nix
> @@ -1,28 +1,30 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "cloudsmith-api";
> -  version = "2.0.0";
> -
> +  pname = "0";
> +  version = "2.0.1";

What happened here?
```suggestion
  pname = "cloudsmith-api";
  version = "2.0.1";
```

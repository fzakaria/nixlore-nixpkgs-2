From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.lektor: 3.3.4 -> 3.4.0b1
Date: Sun, 21 Aug 2022 01:53:31 +0000
Message-ID: <187576.rc950773578@nixpkgs.nixlore.dev>
In-Reply-To: <187576.patch.2d13bd2e23e8@nixpkgs.nixlore.dev>
References: <187576@nixpkgs.nixlore.dev> <187576.patch.2d13bd2e23e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187576#discussion_r950773578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lektor/default.nix b/pkgs/development/python-modules/lektor/default.nix
> @@ -23,11 +23,12 @@
> [...]
>  , werkzeug
> +, deprecated
>  }:
>  
>  buildPythonPackage rec {
>    pname = "lektor";
> -  version = "3.3.5";
> +  version = "3.4.0b1";

Thats a pre release https://github.com/lektor/lektor/releases/tag/v3.4.0b1

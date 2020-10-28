From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 0.116.4 -> 0.117.0 (+ additional package updates)
Date: Wed, 28 Oct 2020 21:05:27 +0000
Message-ID: <101968.rc513759858@nixpkgs.nixlore.dev>
In-Reply-To: <101968.rc513755299@nixpkgs.nixlore.dev>
References: <101968@nixpkgs.nixlore.dev> <101968.rc513755299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101968#discussion_r513759858
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpx/default.nix b/pkgs/development/python-modules/httpx/default.nix
> @@ -1,71 +1,61 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "httpx";
> -  version = "0.14.2";
> -  disabled = isPy27;
> +  version = "0.16.1";
> +  disabled = pythonOlder "3.6";

Probably related to https://github.com/encode/httpx/commit/354c4cac1f1796ee4d8861a4c978807398852ad5.

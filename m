From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dmarc-metrics-exporter: 0.6.1 -> 0.8.0
Date: Sun, 18 Dec 2022 12:28:17 +0000
Message-ID: <206523.rc1051591165@nixpkgs.nixlore.dev>
In-Reply-To: <206523.rc1051443140@nixpkgs.nixlore.dev>
References: <206523@nixpkgs.nixlore.dev> <206523.rc1051443140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206523#discussion_r1051591165
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
> @@ -11,21 +11,24 @@
> [...]
>  , pythonOlder
>  }:
>  
>  buildPythonPackage rec {
>    pname = "uvicorn";
> -  version = "0.18.2";
> +  version = "0.20.0";
>    disabled = pythonOlder "3.6";

Thanks, fixed!

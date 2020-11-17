From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.uvicorn 0.11.5 -> 0.12.2 and fix tests on darwin
Date: Tue, 17 Nov 2020 04:01:16 +0000
Message-ID: <104006.rc524870131@nixpkgs.nixlore.dev>
In-Reply-To: <104006.patch.2f4e88794407@nixpkgs.nixlore.dev>
References: <104006@nixpkgs.nixlore.dev> <104006.patch.2f4e88794407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104006#discussion_r524870131
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
> @@ -7,16 +7,17 @@
> [...]
>  , requests
>  , isPy27
>  }:
>  
>  buildPythonPackage rec {
>    pname = "uvicorn";
> -  version = "0.11.5";
> +  version = "0.12.2";

Version bump, but no hash change.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gpapi: unbreak
Date: Thu, 13 May 2021 16:40:52 +0000
Message-ID: <122334.rc631948160@nixpkgs.nixlore.dev>
In-Reply-To: <122334.patch.7ca0dd6c0a4f@nixpkgs.nixlore.dev>
References: <122334@nixpkgs.nixlore.dev> <122334.patch.7ca0dd6c0a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122334#discussion_r631948160
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpapi/default.nix b/pkgs/development/python-modules/gpapi/default.nix
> @@ -14,11 +18,15 @@ buildPythonPackage rec {
>      sha256 = "0ampvsv97r3hy1cakif4kmyk1ynf3scbvh4fbk02x7xrxn4kl38w";
>    };
>  
> -  propagatedBuildInputs = [ requests protobuf pycryptodome ];
> +  doCheck = false;

please add a comment as to why tests are disabled. Otherwise LGTM

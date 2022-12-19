From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dmarc-metrics-exporter: 0.6.1 -> 0.8.0
Date: Mon, 19 Dec 2022 15:21:11 +0000
Message-ID: <206523.rc1052335224@nixpkgs.nixlore.dev>
In-Reply-To: <206523.patch.29ad89a851f2@nixpkgs.nixlore.dev>
References: <206523@nixpkgs.nixlore.dev> <206523.patch.29ad89a851f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206523#discussion_r1052335224
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/tests.nix b/pkgs/development/python-modules/uvicorn/tests.nix
> @@ -18,6 +18,8 @@ buildPythonPackage rec {
>  
>    src = uvicorn.testsout;
>  
> +  format = "other";

same here

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockpy: init at 5.0.0
Date: Wed, 24 Mar 2021 11:18:46 +0000
Message-ID: <117406.rc600386505@nixpkgs.nixlore.dev>
In-Reply-To: <117406.patch.d26c90552786@nixpkgs.nixlore.dev>
References: <117406@nixpkgs.nixlore.dev> <117406.patch.d26c90552786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117406#discussion_r600386505
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/knockpy/default.nix b/pkgs/tools/security/knockpy/default.nix
> @@ -0,0 +1,44 @@
> +{ lib
> +, beautifulsoup4
> +, buildPythonApplication
> +, colorama
> +, fetchFromGitHub
> +, pythonOlder
> +, requests

```suggestion
, python3
```

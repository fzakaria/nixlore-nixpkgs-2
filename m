From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] md2gemini: init at 1.8.1
Date: Mon, 29 Mar 2021 07:56:38 +0000
Message-ID: <117917.rc603083001@nixpkgs.nixlore.dev>
In-Reply-To: <117917.patch.b6bb9ebd4148@nixpkgs.nixlore.dev>
References: <117917@nixpkgs.nixlore.dev> <117917.patch.b6bb9ebd4148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117917#discussion_r603083001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/md2gemini/default.nix b/pkgs/development/python-modules/md2gemini/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, buildPythonPackage, fetchPypi, mistune_2, cjkwrap, wcwidth, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "md2gemini";
> +  version = "1.8.1";
> +
> +  propagatedBuildInputs = [ mistune_2 cjkwrap wcwidth ];
> +  checkInputs = [ pytest ];

```suggestion
```

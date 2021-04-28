From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbo: init at 0.2.1
Date: Wed, 28 Apr 2021 22:53:01 +0000
Message-ID: <121061.rc622619331@nixpkgs.nixlore.dev>
In-Reply-To: <121061.r647701936@nixpkgs.nixlore.dev>
References: <121061@nixpkgs.nixlore.dev> <121061.r647701936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121061#discussion_r622619331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, fetchFromGitHub, python3, awscli }:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "nimbo";
> +  version = "v0.2.1";
> +
> +  disabled = python3.pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.6";
```

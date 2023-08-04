From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Fri, 04 Aug 2023 07:10:05 +0000
Message-ID: <241558.rc1284064828@nixpkgs.nixlore.dev>
In-Reply-To: <241558.patch.c11849c760e4@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.patch.c11849c760e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1284064828
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -0,0 +1,200 @@
> [...]
> +, boto3
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "gradio";
> +  version = "3.20.1";
> +  format = "pyproject";
> +  disabled = pythonOlder "3.7";

```suggestion
  format = "pyproject";

  disabled = pythonOlder "3.7";
```

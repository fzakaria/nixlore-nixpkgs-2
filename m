From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] plaso: init at 20230311
Date: Wed, 24 Apr 2024 09:21:04 +0000
Message-ID: <232046.rc1577575205@nixpkgs.nixlore.dev>
In-Reply-To: <232046.patch.9380a7f84dcd@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev> <232046.patch.9380a7f84dcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046#discussion_r1577575205
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/acstore/default.nix b/pkgs/development/python-modules/acstore/default.nix
> @@ -0,0 +1,21 @@
> +{ buildPythonPackage, fetchPypi, lib }:
> +
> +buildPythonPackage rec {
> +  pname = "acstore";
> +
> +  version = "20230226";

The latest release would be `20240407`.

```suggestion
  pname = "acstore";
  version = "20230226";
  pyproject = true;
```

and add `build-system = [ setuptools ];` after `src`.

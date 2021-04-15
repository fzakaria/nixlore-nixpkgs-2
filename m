From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add couple python dependencies
Date: Thu, 15 Apr 2021 21:30:28 +0000
Message-ID: <119573.rc614403999@nixpkgs.nixlore.dev>
In-Reply-To: <119573.r637143796@nixpkgs.nixlore.dev>
References: <119573@nixpkgs.nixlore.dev> <119573.r637143796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119573#discussion_r614403999
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pySMART_smartx/default.nix b/pkgs/development/python-modules/pySMART_smartx/default.nix
> @@ -0,0 +1,20 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pySMART.smartx";

```suggestion
  pname = "pysmart-smartx";
```

See https://nixos.org/manual/nixpkgs/unstable/#contributing

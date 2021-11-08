From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2.7-filelock: Init version 3.2.1 for Python 2
Date: Mon, 08 Nov 2021 23:31:21 +0000
Message-ID: <145121.rc745172518@nixpkgs.nixlore.dev>
In-Reply-To: <145121.rc745145160@nixpkgs.nixlore.dev>
References: <145121@nixpkgs.nixlore.dev> <145121.rc745145160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145121#discussion_r745172518
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filelock/3.2.nix b/pkgs/development/python-modules/filelock/3.2.nix
> @@ -0,0 +1,18 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "filelock";
> +  version = "3.2.0";

Please also fix the commit message:

```
python2Modules.filelock: init at 3.2.1
```

Keep the commit message details.

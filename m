From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx-graphsurgeon: init at 0.3.25
Date: Tue, 05 Sep 2023 21:15:41 +0000
Message-ID: <213907.rc1316413728@nixpkgs.nixlore.dev>
In-Reply-To: <213907.patch.5534a65f3577@nixpkgs.nixlore.dev>
References: <213907@nixpkgs.nixlore.dev> <213907.patch.5534a65f3577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213907#discussion_r1316413728
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx-graphsurgeon/default.nix b/pkgs/development/python-modules/onnx-graphsurgeon/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, buildPythonPackage
> +, onnx
> +, numpy
> +}:
> +
> +buildPythonPackage {
> +  pname = "onnx-graphsurgeon";
> +  version = "0.3.25";

```suggestion
  version = "0.3.25";
  format = "setuptools";
```

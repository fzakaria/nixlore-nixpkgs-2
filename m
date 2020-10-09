From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxconverter-common: init at 1.7.0
Date: Fri, 09 Oct 2020 16:32:31 +0000
Message-ID: <100093.rc502545890@nixpkgs.nixlore.dev>
In-Reply-To: <100093.patch.1bb926141c48@nixpkgs.nixlore.dev>
References: <100093@nixpkgs.nixlore.dev> <100093.patch.1bb926141c48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100093#discussion_r502545890
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnxconverter-common/default.nix b/pkgs/development/python-modules/onnxconverter-common/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit pname version;
> +    format = "wheel";
> +    sha256 = "1mgfxvcii4h6d7z2zbr5979aajhdblayfpaakm0vv9ka313i0dvd";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/microsoft/onnxconverter-common/";
> +    description = "functions and utilities for converting from variousAI frameworks to ONNX";

```suggestion
    description = "Functions and utilities for converting from variousAI frameworks to ONNX";
```

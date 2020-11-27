From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxconverter-common: init at 1.7.0
Date: Fri, 27 Nov 2020 22:34:37 +0000
Message-ID: <100093.rc531799916@nixpkgs.nixlore.dev>
In-Reply-To: <100093.rc502545671@nixpkgs.nixlore.dev>
References: <100093@nixpkgs.nixlore.dev> <100093.rc502545671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100093#discussion_r531799916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnxconverter-common/default.nix b/pkgs/development/python-modules/onnxconverter-common/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "onnxconverter_common";
> +  version = "1.7.0";
> +
> +  propagatedBuildInputs = [ protobuf numpy requests onnx ];
> +  format = "wheel";
> +  src = fetchPypi {
> +    inherit pname version;
> +    format = "wheel";

> @jonringer It looks like pypi only provides a wheel: [pypi.org/project/onnxconverter-common/1.7.0/#files](https://pypi.org/project/onnxconverter-common/1.7.0/#files)
> So are you suggesting that I `fetchFromGitHub` and build from source, rather than using `fetchPypi`?

Yes

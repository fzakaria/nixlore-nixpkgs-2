From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxconverter-common: init at 1.7.0
Date: Mon, 18 Jan 2021 19:08:30 +0000
Message-ID: <100093.rc559754738@nixpkgs.nixlore.dev>
In-Reply-To: <100093.rc502545671@nixpkgs.nixlore.dev>
References: <100093@nixpkgs.nixlore.dev> <100093.rc502545671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100093#discussion_r559754738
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

Please fetch from github.

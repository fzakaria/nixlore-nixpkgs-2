From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Wed, 05 Apr 2023 22:48:05 +0000
Message-ID: <222273.rc1159098045@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1159045723@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1159045723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1159098045
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +in
> +buildPythonPackage {
> +  inherit pname version;
> +
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "openai";

is this a blocker for merging? seems like `torch.compile` is working without their custom fork?

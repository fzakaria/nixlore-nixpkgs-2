From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Wed, 05 Apr 2023 22:55:40 +0000
Message-ID: <222273.rc1159101692@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1159045723@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1159045723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1159101692
X-GitHub-Login: SomeoneSerge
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

I only tested the runtime for CPU and CUDA. I just started working on making cudaSupport in the triton expression optional, but I stopped myself because I that meant growing the scope of the PR and delaying the merge even further

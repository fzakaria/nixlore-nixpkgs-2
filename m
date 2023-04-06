From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] WIP: python3Packages.openai-triton: make cudaSupport optional
Date: Thu, 06 Apr 2023 22:12:23 +0000
Message-ID: <224898.rc1160297859@nixpkgs.nixlore.dev>
In-Reply-To: <224898.rc1160204792@nixpkgs.nixlore.dev>
References: <224898@nixpkgs.nixlore.dev> <224898.rc1160204792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224898#discussion_r1160297859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -5,7 +5,9 @@
>  , fetchFromGitHub
>  , addOpenGLRunpath
>  , cmake
> +, config
>  , cudaPackages ? { }
> +, cudaSupport ? config.cudaSupport or false

> Oh, so `config` already supports options?!!

It does since ~4 years but people only really started using it a year ago. Glad that that helps you.

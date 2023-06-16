From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Fri, 16 Jun 2023 07:32:49 +0000
Message-ID: <227145.rc1231894199@nixpkgs.nixlore.dev>
In-Reply-To: <227145.patch.f0f7e3db76fd@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.patch.f0f7e3db76fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1231894199
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -18,12 +18,14 @@
>  , autoPatchelfHook
>  , buildPythonPackage
>  , config
> -, cudnn ? cudaPackages.cudnn

is cudnn no longer a dependency?

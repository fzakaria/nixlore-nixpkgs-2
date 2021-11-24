From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensorflow: 2.4.2 -> 2.7.0
Date: Wed, 24 Nov 2021 21:35:52 +0000
Message-ID: <147081.rc756433879@nixpkgs.nixlore.dev>
In-Reply-To: <147081.rc756422599@nixpkgs.nixlore.dev>
References: <147081@nixpkgs.nixlore.dev> <147081.rc756422599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147081#discussion_r756433879
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -354,6 +411,14 @@ in buildPythonPackage {
>  
>    src = bazel-build.python;
>  
> +  postPatch = ''

Done

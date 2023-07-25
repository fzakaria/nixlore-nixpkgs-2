From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tensorflow, tensorboard, tensorboard-data-server
Date: Tue, 25 Jul 2023 11:14:55 +0000
Message-ID: <243066.rc1273379449@nixpkgs.nixlore.dev>
In-Reply-To: <243066.patch.45d6f6aa295e@nixpkgs.nixlore.dev>
References: <243066@nixpkgs.nixlore.dev> <243066.patch.45d6f6aa295e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243066#discussion_r1273379449
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboard/default.nix b/pkgs/development/python-modules/tensorboard/default.nix
> @@ -24,15 +24,14 @@
>  
>  buildPythonPackage rec {
>    pname = "tensorboard";
> -  version = "2.11.0";
> +  version = "2.13.0";
>    format = "wheel";
> -  disabled = pythonOlder "3.6" || pythonAtLeast "3.11";

@dav-dap this line was changed in https://github.com/NixOS/nixpkgs/pull/242660 , and now this PR has merge conflicts.

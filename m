From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorboardx: fix build after upgrade to PyTorch 1.6
Date: Tue, 10 Nov 2020 18:06:30 +0000
Message-ID: <97261.rc520765738@nixpkgs.nixlore.dev>
In-Reply-To: <97261.rc484030016@nixpkgs.nixlore.dev>
References: <97261@nixpkgs.nixlore.dev> <97261.rc484030016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97261#discussion_r520765738
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
> @@ -19,6 +19,12 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ numpy protobuf six ];
>  
> +  # apparently torch API changed a bit at 1.6

Sorry, I misinterpreted

> Personally, I found even `tensorboardX-1.6` more than enough for my needs, so I propose to wait for upstream to catch up with recent dependencies versions.

as that you you wanted to wait until upstream patches for PyTorch 1.6.

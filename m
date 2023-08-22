From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.astropy: fix build dependencies
Date: Tue, 22 Aug 2023 04:49:15 +0000
Message-ID: <250215.rc1300901816@nixpkgs.nixlore.dev>
In-Reply-To: <250215.patch.38fcb2822859@nixpkgs.nixlore.dev>
References: <250215@nixpkgs.nixlore.dev> <250215.patch.38fcb2822859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250215#discussion_r1300901816
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
> @@ -32,14 +33,18 @@ buildPythonPackage {
>      hash = "sha256-9q4noHf46oSQPvp2x5C5hWFzQaAISw0hw5H3o/MyrCM=";
>    };
>  
> -  SETUPTOOLS_SCM_PRETEND_VERSION = version;

Is it OK to remove this?

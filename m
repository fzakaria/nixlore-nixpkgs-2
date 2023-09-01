From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.magic-wormhole: fix tests in darwin sandbox
Date: Fri, 01 Sep 2023 13:14:34 +0000
Message-ID: <252488.rc1313012212@nixpkgs.nixlore.dev>
In-Reply-To: <252488.patch.ee4f4ad14c69@nixpkgs.nixlore.dev>
References: <252488@nixpkgs.nixlore.dev> <252488.patch.ee4f4ad14c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252488#discussion_r1313012212
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix b/pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix
> @@ -48,6 +49,12 @@ buildPythonPackage rec {
>      twisted
>    ];
>  
> +  # Fails in Darwin's sandbox

What is this doing? I'm wondering if we could use the `disableTests`/`disableTestPaths` attrs you've used in the other package.

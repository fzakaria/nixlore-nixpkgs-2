From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Wed, 07 Jul 2021 21:27:41 +0000
Message-ID: <128145.rc665717532@nixpkgs.nixlore.dev>
In-Reply-To: <128145.rc659191459@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.rc659191459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r665717532
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -285,6 +285,10 @@ in {
>      pytestCheckHook = self.pytestCheckHook_6_1;
>    };
>  
> +  aiohttp-apispec = callPackage ../development/python-modules/aiohttp-apispec {
> +    webargs = self.webargs5;

Can you suggest an alternative?

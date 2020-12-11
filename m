From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofimoji: unbreak
Date: Fri, 11 Dec 2020 14:35:04 +0000
Message-ID: <106636.rc540990858@nixpkgs.nixlore.dev>
In-Reply-To: <106636.rc540961787@nixpkgs.nixlore.dev>
References: <106636@nixpkgs.nixlore.dev> <106636.rc540961787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106636#discussion_r540990858
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofimoji/default.nix b/pkgs/applications/misc/rofimoji/default.nix
> @@ -25,6 +25,8 @@ buildPythonApplication rec {
>      sha256 = "08ayndpifr04njpijc5n5ii5nvibfpab39p6ngyyj0pb43792a8j";
>    };
>  
> +  patches = [ ./fix-pyxdg-version.patch ];

I hadn't thought about this. Good point.

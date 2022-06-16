From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.ansible-lint: 5.3.2 -> 6.0.2
Date: Thu, 16 Jun 2022 17:43:58 +0000
Message-ID: <166283.rc899367557@nixpkgs.nixlore.dev>
In-Reply-To: <166283.rc897522802@nixpkgs.nixlore.dev>
References: <166283@nixpkgs.nixlore.dev> <166283.rc897522802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166283#discussion_r899367557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
> @@ -82,7 +91,7 @@ buildPythonPackage rec {
>      "test_discover_lintables_umlaut"
>    ];
>  
> -  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ansible-base ]}" ];
> +  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ansible-core ]}" ];

I don't think any package depends on it https://gist.github.com/GrahamcOfBorg/b11b079c306b2cf85de90b3602db9981

and we should probably move it out of pythonPackages

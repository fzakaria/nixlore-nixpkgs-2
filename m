From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests: patch in CA bundles
Date: Thu, 17 Jun 2021 02:52:10 +0000
Message-ID: <123318.rc653187480@nixpkgs.nixlore.dev>
In-Reply-To: <123318.rc653173244@nixpkgs.nixlore.dev>
References: <123318@nixpkgs.nixlore.dev> <123318.rc653173244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123318#discussion_r653187480
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
> @@ -20,6 +20,8 @@ buildPythonPackage rec {
>      sha256 = "sha256-J5c91KkEpPE7JjoZyGbBO5KjntHJZGVfAl8/jT11uAQ=";
>    };
>  
> +  patches = [ ./0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch ];

I mean the nix expression, as generally I wouldn't expect most patches to contain much info (although they can)

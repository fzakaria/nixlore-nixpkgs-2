From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests: patch in CA bundles
Date: Thu, 17 Jun 2021 07:08:56 +0000
Message-ID: <123318.rc653286585@nixpkgs.nixlore.dev>
In-Reply-To: <123318.rc653173244@nixpkgs.nixlore.dev>
References: <123318@nixpkgs.nixlore.dev> <123318.rc653173244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123318#discussion_r653286585
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
> @@ -20,6 +20,8 @@ buildPythonPackage rec {
>      sha256 = "sha256-J5c91KkEpPE7JjoZyGbBO5KjntHJZGVfAl8/jT11uAQ=";
>    };
>  
> +  patches = [ ./0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch ];

I see. Well, I think I'll just leave it as is for now (with detailed info in the patch file) since both of you seem to be OK with that. I actually think the patch filename visible in the .nix file already contains enough detail for people to understand generally what it's doing. Thanks for the feedback!

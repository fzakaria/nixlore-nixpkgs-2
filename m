From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix treeo, treex, elegy
Date: Tue, 29 Mar 2022 17:47:33 +0000
Message-ID: <166167.rc837746670@nixpkgs.nixlore.dev>
In-Reply-To: <166167.patch.db60f460b674@nixpkgs.nixlore.dev>
References: <166167@nixpkgs.nixlore.dev> <166167.patch.db60f460b674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166167#discussion_r837746670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treeo/default.nix b/pkgs/development/python-modules/treeo/default.nix
> @@ -8,21 +8,16 @@
>  
>  buildPythonPackage rec {
>    pname = "treeo";
> -  version = "0.4.0";
> +  version = "0.0.9";

We are intentionally downgrading?

From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix treeo, treex, elegy
Date: Tue, 29 Mar 2022 22:21:26 +0000
Message-ID: <166167.rc837956141@nixpkgs.nixlore.dev>
In-Reply-To: <166167.rc837896234@nixpkgs.nixlore.dev>
References: <166167@nixpkgs.nixlore.dev> <166167.rc837896234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166167#discussion_r837956141
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treeo/default.nix b/pkgs/development/python-modules/treeo/default.nix
> @@ -8,21 +8,18 @@
>  
>  buildPythonPackage rec {
>    pname = "treeo";
> -  version = "0.4.0";
> +  # At the time of writing (2022-03-29) the latest version is 0.0.11 but that is
> +  # incompatible with other packages, esp. treex. See https://github.com/cgarciae/treex/issues/68.

Fixed in https://github.com/NixOS/nixpkgs/pull/166167/commits/31da3adfc2a8ac2c302c2809486abbfc5895ad10.

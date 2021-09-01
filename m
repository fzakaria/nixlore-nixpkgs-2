From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Package set updates
Date: Wed, 01 Sep 2021 19:24:48 +0000
Message-ID: <135832.rc700506180@nixpkgs.nixlore.dev>
In-Reply-To: <135832.rc700299206@nixpkgs.nixlore.dev>
References: <135832@nixpkgs.nixlore.dev> <135832.rc700299206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135832#discussion_r700506180
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
> @@ -44,6 +44,8 @@ buildPythonPackage rec {
>      "test_hdbscan_boruvka_balltree_matches"
>    ];
>  
> +  pythonImportsCheck = [ "hdbscan" ];

Done.

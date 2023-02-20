From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.screed: 1.1.1 -> 1.1.2
Date: Mon, 20 Feb 2023 11:05:21 +0000
Message-ID: <217269.rc1111795976@nixpkgs.nixlore.dev>
In-Reply-To: <217269.patch.d83759c1af24@nixpkgs.nixlore.dev>
References: <217269@nixpkgs.nixlore.dev> <217269.patch.d83759c1af24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217269#discussion_r1111795976
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/screed/default.nix b/pkgs/development/python-modules/screed/default.nix
> @@ -32,11 +32,12 @@ buildPythonPackage rec {
>      "Test_fq_shell_command"
>    ];
>  
> -  propagatedBuildInputs = [ bz2file setuptools ];
> +  propagatedBuildInputs = [ setuptools ];

Maybe `setuptools` can auto be removed? Upstream has replaced uses of `pkg_resources`.

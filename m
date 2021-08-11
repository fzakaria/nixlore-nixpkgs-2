From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geomet: 0.2.1 -> 0.3.0
Date: Wed, 11 Aug 2021 18:06:39 +0000
Message-ID: <133432.rc687060528@nixpkgs.nixlore.dev>
In-Reply-To: <133432.rc686562767@nixpkgs.nixlore.dev>
References: <133432@nixpkgs.nixlore.dev> <133432.rc686562767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133432#discussion_r687060528
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
> @@ -35,6 +35,10 @@ buildPythonPackage rec {
>      sha256 = "1dn7iiavsrhh6i9hcyw0mk8j95r5ym0gbrvdca998hx2rnz5ark6";
>    };
> 
> +  postPatch = ''
> +    substituteInPlace setup.py --replace 'geomet>=0.1,<0.3' 'geomet'

Feel free to open an issue with them telling them all tests seem to pass with 0.3.

From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geomet: 0.2.1 -> 0.3.0
Date: Thu, 12 Aug 2021 08:00:04 +0000
Message-ID: <133432.rc687480021@nixpkgs.nixlore.dev>
In-Reply-To: <133432.rc686562767@nixpkgs.nixlore.dev>
References: <133432@nixpkgs.nixlore.dev> <133432.rc686562767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133432#discussion_r687480021
X-GitHub-Login: turion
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

I did that in https://datastax-oss.atlassian.net/browse/PYTHON-1280, hopefully that's the right place.

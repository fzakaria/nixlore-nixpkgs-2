From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Sat, 29 Aug 2020 21:29:10 +0000
Message-ID: <96624.rc479691764@nixpkgs.nixlore.dev>
In-Reply-To: <96624.rc479690279@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev> <96624.rc479690279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#discussion_r479691764
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debtcollector/default.nix b/pkgs/development/python-modules/debtcollector/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +in
> +buildPythonPackage rec {
> +  pname = "debtcollector";
> +  version = "2.2.0";
> +
> +  src = fetchPypi {
> +    pname = "debtcollector";

I like having pname hard-written in fetchers because sometimes the name doesn't match the derivation pname. I also find it easier to read instead of constantly having to search for the values above. But if this a convention, I'm happy to follow it.

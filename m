From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monty: add missing pydanctic and tqdm dependencies
Date: Fri, 07 May 2021 21:44:15 +0000
Message-ID: <122097.rc628551455@nixpkgs.nixlore.dev>
In-Reply-To: <122097.rc628483597@nixpkgs.nixlore.dev>
References: <122097@nixpkgs.nixlore.dev> <122097.rc628483597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122097#discussion_r628551455
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
> @@ -27,14 +29,7 @@ buildPythonPackage rec {
>    };
>  
>    checkInputs = [ lsof nose numpy msgpack coverage coveralls pymongo];

https://github.com/materialsvirtuallab/monty/search?q=tqdm

tqdm is used outside of tests.

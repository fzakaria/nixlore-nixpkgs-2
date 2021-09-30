From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Thu, 30 Sep 2021 01:45:40 +0000
Message-ID: <137069.rc718997164@nixpkgs.nixlore.dev>
In-Reply-To: <137069.rc718715633@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.rc718715633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r718997164
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clang/common.nix b/pkgs/development/python-modules/clang/common.nix
> @@ -0,0 +1,25 @@
> [...]
> +  inherit version;
> +  pname = "clang";
> +
> +  src = fetchPypi {
> +    inherit pname sha256 version;
> +  };
> +
> +  checkInputs = [ nose ];

Done in https://github.com/NixOS/nixpkgs/pull/137069/commits/bc1bff341e3bb1e42120d8afc227d175d9badcb0.

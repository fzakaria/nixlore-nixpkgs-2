From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Wed, 24 Mar 2021 11:13:10 +0000
Message-ID: <117447.rc600382621@nixpkgs.nixlore.dev>
In-Reply-To: <117447.patch.87070c714369@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev> <117447.patch.87070c714369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#discussion_r600382621
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/koka/default.nix b/pkgs/development/compilers/koka/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  isExecutable = true;
> +  libraryToolDepends = [ hpack ];
> +  executableHaskellDepends = [
> +    array base bytestring cond containers directory haskeline mtl
> +    parsec process text time cmake kklib
> +  ];
> +  executableToolDepends = [ alex ];
> +  testHaskellDepends = [

You can remove all these and the inputs as well as I don't think we will be able to run tests anytime soon as they need stack.

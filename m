From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ssdeep: enable tests
Date: Sun, 12 Dec 2021 14:52:12 +0000
Message-ID: <150418.rc767285262@nixpkgs.nixlore.dev>
In-Reply-To: <150418.patch.5e4b6df585a9@nixpkgs.nixlore.dev>
References: <150418@nixpkgs.nixlore.dev> <150418.patch.5e4b6df585a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150418#discussion_r767285262
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssdeep/default.nix b/pkgs/development/python-modules/ssdeep/default.nix
> @@ -1,33 +1,51 @@
> [...]
> +    hash = "sha256-eAB4/HmPGj/ngHrqkOlY/kTdY5iUEBHxrsRYjR/RNyw=";
>    };
>  
> -  buildInputs = [ pkgs.ssdeep pytest-runner ];
> -  checkInputs = [ pytest ];
> -  propagatedBuildInputs = [ cffi six ];
> +  buildInputs = [
> +    ssdeep

:+1: .

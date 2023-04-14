From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beautifulsoup4: fix cross
Date: Fri, 14 Apr 2023 20:59:46 +0000
Message-ID: <226121.rc1167270695@nixpkgs.nixlore.dev>
In-Reply-To: <226121@nixpkgs.nixlore.dev>
References: <226121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226121#discussion_r1167270695
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beautifulsoup4/default.nix b/pkgs/development/python-modules/beautifulsoup4/default.nix
> @@ -25,7 +25,7 @@ buildPythonPackage rec {
>    };
>  
>    nativeBuildInputs = [
> -    sphinxHook
> +    python.pythonForBuild.pkgs.sphinxHook

the hook splicing got broken in https://github.com/NixOS/nixpkgs/pull/194205

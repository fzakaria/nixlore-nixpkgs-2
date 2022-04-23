From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.platformdirs: 2.5.1 -> 2.5.2
Date: Sat, 23 Apr 2022 15:29:13 +0000
Message-ID: <169926.rc856932755@nixpkgs.nixlore.dev>
In-Reply-To: <169926.patch.e63edadf368a@nixpkgs.nixlore.dev>
References: <169926@nixpkgs.nixlore.dev> <169926.patch.e63edadf368a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169926#discussion_r856932755
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/platformdirs/default.nix b/pkgs/development/python-modules/platformdirs/default.nix
> @@ -1,32 +1,29 @@
> [...]
>    disabled = pythonOlder "3.7";
>  
> -  src = fetchFromGitHub {
> -    owner = pname;
> -    repo = pname;
> -    rev = version;
> -    sha256 = "sha256-z6WIwTWLlc/chNRxt3dqqa/IxYj1BBTcQ6OcfliHrvA=";
> +  src = fetchPypi {

Why do we need to switch to use the source from PyPI?

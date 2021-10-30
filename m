From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs/development: switch to fetchFromGitHub part 1
Date: Sat, 30 Oct 2021 17:18:36 +0000
Message-ID: <143835.rc739678006@nixpkgs.nixlore.dev>
In-Reply-To: <143835.rc739675994@nixpkgs.nixlore.dev>
References: <143835@nixpkgs.nixlore.dev> <143835.rc739675994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143835#discussion_r739678006
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside/default.nix b/pkgs/development/python-modules/pyside/default.nix
> @@ -1,14 +1,15 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/PySide/PySide/archive/${version}.tar.gz";
> -    sha256 = "90f2d736e2192ac69e5a2ac798fce2b5f7bf179269daa2ec262986d488c3b0f7";
> +  src = fetchFromGitHub {
> +    owner = "PySide";
> +    repo = "PySide";
> +    rev = version;
> +    sha256 = "sha256-1s62HJriWWEik0maLqQP1EQeYzrQ6icYPRaYqShqGj0=";

i checked it again and got the same results `sha256-1s62HJriWWEik0maLqQP1EQeYzrQ6icYPRaYqShqGj0=`.

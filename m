From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.{shiboken,pyside}6: init at 6.5.0
Date: Wed, 10 May 2023 11:21:41 +0000
Message-ID: <230986.rc1189762548@nixpkgs.nixlore.dev>
In-Reply-To: <230986.rc1189629838@nixpkgs.nixlore.dev>
References: <230986@nixpkgs.nixlore.dev> <230986.rc1189629838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230986#discussion_r1189762548
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +  ];
> +
> +  buildInputs = [
> +    python

Changed `python` to be in `nativeBuildInputs` to match `pyside2` :+1:

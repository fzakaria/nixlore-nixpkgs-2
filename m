From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plyer: init at 2.0.0
Date: Thu, 09 Sep 2021 07:59:50 +0000
Message-ID: <136902.rc705084785@nixpkgs.nixlore.dev>
In-Reply-To: <136902.rc705077790@nixpkgs.nixlore.dev>
References: <136902@nixpkgs.nixlore.dev> <136902.rc705077790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136902#discussion_r705084785
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    touch $HOME/.config/user-dirs.dirs
> +    mkdir -p $HOME/Pictures/
> +  '';
> +  checkPhase = ''
> +    runHook preCheck
> +    ${python.interpreter} -m unittest discover \
> +      --start-directory plyer/tests \
> +      --top-level-directory .

and pytestCheckHook if so?

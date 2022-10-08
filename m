From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.linien: init at 0.5.3
Date: Sat, 08 Oct 2022 23:54:12 +0000
Message-ID: <195144.rc990709773@nixpkgs.nixlore.dev>
In-Reply-To: <195144.patch.6268b73b793b@nixpkgs.nixlore.dev>
References: <195144@nixpkgs.nixlore.dev> <195144.patch.6268b73b793b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195144#discussion_r990709773
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrp3/default.nix b/pkgs/development/python-modules/pyrp3/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  postBuild = ''
> +    python setup.py lib_build
> +  '';
> +  preInstall = ''
> +    python setup.py lib_install
> +  '';
> +  # No tests
> +  doCheck = false;

`pythonImportsCheck` though?

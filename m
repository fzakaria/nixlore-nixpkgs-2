From: "putchar" <putchar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subprocess-tee: init at 0.3.2
Date: Sat, 24 Jul 2021 12:36:49 +0000
Message-ID: <130576.rc675994349@nixpkgs.nixlore.dev>
In-Reply-To: <130576.rc674840744@nixpkgs.nixlore.dev>
References: <130576@nixpkgs.nixlore.dev> <130576.rc674840744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130576#discussion_r675994349
X-GitHub-Login: putchar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subprocess-tee/default.nix b/pkgs/development/python-modules/subprocess-tee/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  checkInputs = [
> +    pytest
> +    enrich
> +  ];
> +
> +  checkPhase = ''
> +    pytest
> +  '';

thanks. i am doing the change now

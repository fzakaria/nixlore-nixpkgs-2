From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.userpath: init at 1.4.1
Date: Mon, 24 Aug 2020 02:14:41 +0000
Message-ID: <96114.rc475307404@nixpkgs.nixlore.dev>
In-Reply-To: <96114.rc475293882@nixpkgs.nixlore.dev>
References: <96114@nixpkgs.nixlore.dev> <96114.rc475293882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96114#discussion_r475307404
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/userpath/default.nix b/pkgs/development/python-modules/userpath/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  # We should skip tox dependencies installation to run tests but
> +  # tox doesn't have such an option yet (https://github.com/tox-dev/tox/issues/410)
> +  doCheck = false;
> +
> +  checkPhase = ''
> +    tox
> +  '';

Done.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Fri, 18 Sep 2020 16:52:24 +0000
Message-ID: <91291.rc491073985@nixpkgs.nixlore.dev>
In-Reply-To: <91291.patch.80f006170db3@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.patch.80f006170db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r491073985
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10160,10 +10160,10 @@ in
> [...]
>    pythonInterpreters = callPackage ./../development/interpreters/python {
>      # Overrides that apply to all Python interpreters
> -    pkgs = pkgs // {
> +    pkgs = pkgs.extend (pkgs: _: {
>        qt5 = pkgs.qt514;
>        libsForQt5 = pkgs.libsForQt514;
> -    };
> +    });

please revert

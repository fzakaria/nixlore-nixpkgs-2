From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jmp: init at unstable-2021-10-03
Date: Fri, 31 Dec 2021 19:50:26 +0000
Message-ID: <152972.rc777050113@nixpkgs.nixlore.dev>
In-Reply-To: <152972.rc777048660@nixpkgs.nixlore.dev>
References: <152972@nixpkgs.nixlore.dev> <152972.rc777048660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152972#discussion_r777050113
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jmp/default.nix b/pkgs/development/python-modules/jmp/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  # checkInputs = [
> +  #   pytest
> +  # ];
> +
> +  # The tests are currently broken both for release and `master`: `AttributeError: module 'jmp' has no attribute '_src'`
> +  doCheck = false;

Also we should link to an upstream issue here, or create one if it does not exist yet.

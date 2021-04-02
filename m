From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: init at 0.0.45
Date: Fri, 02 Apr 2021 19:57:26 +0000
Message-ID: <118340.rc606395555@nixpkgs.nixlore.dev>
In-Reply-To: <118340.patch.5d63111cf5e5@nixpkgs.nixlore.dev>
References: <118340@nixpkgs.nixlore.dev> <118340.patch.5d63111cf5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118340#discussion_r606395555
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/milc/default.nix b/pkgs/development/python-modules/milc/default.nix
> @@ -4,31 +4,32 @@
> [...]
> -  # the src repo, so just sanity-check basic functionality.
> +  checkInputs = [ nose2 semver ];
> +
>    checkPhase = ''
> -    patchShebangs ./hello
> -    ./hello | grep "Hello, World"
> +    patchShebangs example hello
> +    nose2

Nice, thank you for cleaning this up.

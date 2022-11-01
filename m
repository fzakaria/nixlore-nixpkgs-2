From: "kcalvinalvin" <kcalvinalvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.compdb: init at 0.2.0
Date: Tue, 01 Nov 2022 06:50:26 +0000
Message-ID: <160492.rc1010124589@nixpkgs.nixlore.dev>
In-Reply-To: <160492.rc962735418@nixpkgs.nixlore.dev>
References: <160492@nixpkgs.nixlore.dev> <160492.rc962735418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160492#discussion_r1010124589
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/compdb/default.nix b/pkgs/development/python-modules/compdb/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0ssq26hp7590zpygxmbyx5z0mqbcajbk94rwlipymj9qsam9s8wy";
> +  };
> +
> +  checkPhase = ''
> +    python -m tests
> +  '';
> +

Changed!

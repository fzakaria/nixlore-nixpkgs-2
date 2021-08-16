From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tubes: init at 0.2.0
Date: Mon, 16 Aug 2021 11:40:26 +0000
Message-ID: <132944.rc689461528@nixpkgs.nixlore.dev>
In-Reply-To: <132944.rc689099351@nixpkgs.nixlore.dev>
References: <132944@nixpkgs.nixlore.dev> <132944.rc689099351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132944#discussion_r689461528
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tubes/default.nix b/pkgs/development/python-modules/tubes/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "sha256:0sg1gg2002h1xsgxigznr1zk1skwmhss72dzk6iysb9k9kdgymcd";
> +  };
> +
> +  propagatedBuildInputs = [ characteristic six twisted ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} -m twisted.trial -j $NIX_BUILD_CORES tubes
> +  '';

Thanks.  I did these two things.

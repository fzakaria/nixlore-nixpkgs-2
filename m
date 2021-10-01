From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: init at 0.0.0+unstable=2021-09-26
Date: Fri, 01 Oct 2021 04:14:38 +0000
Message-ID: <139573.rc719924508@nixpkgs.nixlore.dev>
In-Reply-To: <139573.rc719502735@nixpkgs.nixlore.dev>
References: <139573@nixpkgs.nixlore.dev> <139573.rc719502735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139573#discussion_r719924508
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12789,6 +12789,19 @@ with pkgs;
> [...]
> +    bqn-path = null;
> +  };
> +  cbqn-phase1 = callPackage ../development/interpreters/bqn/cbqn {
> +    bqn-path = "${cbqn-phase0}/bin/bqn";
> +  };
> +  cbqn-phase2 = callPackage ../development/interpreters/bqn/cbqn {
> +    bqn-path = "${cbqn-phase1}/bin/bqn";
> +  };

How exactly this can be made?

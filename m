From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psudohash: init at unstable-2023-05-15
Date: Fri, 28 Jul 2023 01:16:38 +0000
Message-ID: <245421.rc1276983280@nixpkgs.nixlore.dev>
In-Reply-To: <245421.patch.db337899569e@nixpkgs.nixlore.dev>
References: <245421@nixpkgs.nixlore.dev> <245421.patch.db337899569e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245421#discussion_r1276983280
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/psudohash/default.nix b/pkgs/tools/security/psudohash/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "t3l3machus";
> +    repo = "psudohash";
> +    rev = "2d586dec8b5836546ae54b924eb59952a7ee393c";
> +    hash = "sha256-l/Rp9405Wf6vh85PFrRTtTLJE7GPODowseNqEw42J18=";
> +  };
> +
> +  nativeBuildInputs = [ python3 ];
> +  dontBuild = true;

This line can be dropped as there is no makefile and stdenv won't attempt a build.

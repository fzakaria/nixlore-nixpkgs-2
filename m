From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ydata-profiling: init at 4.8.3
Date: Mon, 17 Apr 2023 08:06:18 +0000
Message-ID: <224144.rc1168329894@nixpkgs.nixlore.dev>
In-Reply-To: <224144.patch.22e99916c031@nixpkgs.nixlore.dev>
References: <224144@nixpkgs.nixlore.dev> <224144.patch.22e99916c031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224144#discussion_r1168329894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/visions/default.nix b/pkgs/development/python-modules/visions/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ] ++ passthru.optional-dependencies.type-geometry
> +    ++ passthru.optional-dependencies.type-image-path
> +    ++ passthru.optional-dependencies.plotting;
> +
> +  # errors due to use of deprecated Numpy API:
> +  disabledTests = [ "test_declarative" "test_sequences" ];
> +  disabledTestPaths = [
> +    # errors due to use of deprecated Numpy API:

Is this maybe related to changed pytest settings in setup.cfg or similar?

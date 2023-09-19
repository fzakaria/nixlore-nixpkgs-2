From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 07:12:26 +0000
Message-ID: <249464.rc1329672164@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305964156@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305964156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329672164
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kikit/default.nix b/pkgs/development/python-modules/kikit/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +      shapely
> +      # https://github.com/yaqwsx/KiKit/issues/576
> +      solidpython
> +    ];
> +
> +  nativeBuildInputs = [
> +    versioneer
> +    bc

Marking this resolved. Please reopen if you have any concerns!

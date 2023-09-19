From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 08:06:12 +0000
Message-ID: <249464.rc1329734259@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305967604@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305967604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329734259
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kikit/solidpython/default.nix b/pkgs/development/python-modules/kikit/solidpython/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    "solid"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python interface to the OpenSCAD declarative geometry language";
> +    homepage = "https://github.com/SolidCode/SolidPython";
> +    changelog = "https://github.com/SolidCode/SolidPython/releases/tag/v${version}";
> +    maintainers = with maintainers; [ ];

We thought it would be ok to leave this empty as it's not exposed anywhere. I've added myself as a maintainer, so this should be good to go!

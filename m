From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 08:08:18 +0000
Message-ID: <249464.rc1329736596@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1313458092@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1313458092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329736596
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pcbnew-transition/default.nix b/pkgs/development/python-modules/pcbnew-transition/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pcbnewTransition"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Library that allows you to support both, KiCAD 5 and KiCAD 6 in your plugins";

Updated!

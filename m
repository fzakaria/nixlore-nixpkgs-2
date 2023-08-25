From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Fri, 25 Aug 2023 17:42:45 +0000
Message-ID: <249464.rc1305962737@nixpkgs.nixlore.dev>
In-Reply-To: <249464.patch.58a5da1346aa@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.patch.58a5da1346aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1305962737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/euclid3/default.nix b/pkgs/development/python-modules/euclid3/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "euclid3"
> +  ];
> +
> +  meta = with lib; {
> +    description = "2D and 3D vector, matrix, quaternion and geometry module.";
> +    homepage = "http://code.google.com/p/pyeuclid/";

that site returns a 500

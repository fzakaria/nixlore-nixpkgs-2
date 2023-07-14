From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bitw: init at unstable-2023-04-08
Date: Fri, 14 Jul 2023 22:42:21 +0000
Message-ID: <243544.rc1264224159@nixpkgs.nixlore.dev>
In-Reply-To: <243544.patch.96501ff13977@nixpkgs.nixlore.dev>
References: <243544@nixpkgs.nixlore.dev> <243544.patch.96501ff13977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243544#discussion_r1264224159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitw/default.nix b/pkgs/tools/security/bitw/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0fglyw5gidybzyjlqi255yqrgdx1dp1a4jb5in4gfa9p87gd6nvm";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/mvdan/bitw";
> +    description = "Bitwarden client implementing the freedesktop secrets API";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ lheckemann ma27 hexa raitobezarius ];

Did you just copy maintainers from another package by chance?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stratisd: init at 3.2.2
Date: Wed, 03 Aug 2022 12:57:52 +0000
Message-ID: <184675.rc936630977@nixpkgs.nixlore.dev>
In-Reply-To: <184675.patch.498ba41a450a@nixpkgs.nixlore.dev>
References: <184675@nixpkgs.nixlore.dev> <184675.patch.498ba41a450a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184675#discussion_r936630977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/stratisd/default.nix b/pkgs/tools/filesystems/stratisd/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +  buildFlags = [ "release" "release-min" "docs/stratisd.8" ];
> +
> +  doCheck = true;
> +  checkTarget = "test";
> +
> +  postPatch = ''

postPatch normally goes straight after src.

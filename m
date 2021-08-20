From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.alectryon: patch to fix permission issues
Date: Fri, 20 Aug 2021 11:07:28 +0000
Message-ID: <134529.rc692862802@nixpkgs.nixlore.dev>
In-Reply-To: <134529.rc692425365@nixpkgs.nixlore.dev>
References: <134529@nixpkgs.nixlore.dev> <134529.rc692425365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134529#discussion_r692862802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/alectryon/c779def3fa268e703d4e0ff8ae0b2981e194b269.patch b/pkgs/development/python-modules/alectryon/c779def3fa268e703d4e0ff8ae0b2981e194b269.patch
> @@ -0,0 +1,37 @@
> [...]
> +From: =?UTF-8?q?Cl=C3=A9ment=20Pit-Claudel?= <clement.pitclaudel@live.com>
> +Date: Tue, 17 Aug 2021 11:29:16 -0400
> +Subject: [PATCH] cli: Don't copy permissions of asset files
> +
> +* alectryon/cli.py (copy_assets): Use shutil.copyfile (which does not copy file
> +permissions) instead of shutil.copy.
> +
> +https://github.com/NixOS/nixpkgs/pull/134454

Yes, please do that.

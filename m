From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Mon, 19 Apr 2021 16:04:19 +0000
Message-ID: <119856.rc615979316@nixpkgs.nixlore.dev>
In-Reply-To: <119856.patch.371cebacb563@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.patch.371cebacb563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r615979316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/oci/upload-image.sh b/nixos/maintainers/scripts/oci/upload-image.sh
> @@ -0,0 +1,98 @@
> +#!/bin/sh -eu

I would prefer using bash explicitly because /bin/sh is bash on nixpkgs but dash/ash/etc on other systems.

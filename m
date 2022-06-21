From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad-unstable: 2022-05-06 -> 2022-06-21
Date: Tue, 21 Jun 2022 23:08:09 +0000
Message-ID: <178505.rc903139128@nixpkgs.nixlore.dev>
In-Reply-To: <178505.patch.6a66c0822235@nixpkgs.nixlore.dev>
References: <178505@nixpkgs.nixlore.dev> <178505.patch.6a66c0822235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178505#discussion_r903139128
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/versions.nix b/pkgs/applications/science/electronics/kicad/versions.nix
> @@ -25,23 +25,23 @@
>    };
>    "kicad-unstable" = {

Could you also change the pname and versions so that they would follow the naming scheme, as outlined in the [docs](https://github.com/NixOS/nixpkgs/blob/master/doc/contributing/coding-conventions.chapter.md#package-naming-sec-package-naming)? As per NixOS/rfcs#107.



> If a package is not a release but a commit from a repository, then the version attribute must be the date of that (fetched) commit. The date must be in "unstable-YYYY-MM-DD" format.

From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Fri, 19 Nov 2021 14:51:06 +0000
Message-ID: <146430.rc753257959@nixpkgs.nixlore.dev>
In-Reply-To: <146430.rc752468930@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.rc752468930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r753257959
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moz-phab/default.nix b/pkgs/applications/misc/moz-phab/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, python3Packages, pkgs }:

should I also not pass `python3Packages` for the same reason?

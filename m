From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scriv: init at 1.2.0
Date: Fri, 03 Feb 2023 05:55:03 +0000
Message-ID: <212603.rc1095382112@nixpkgs.nixlore.dev>
In-Reply-To: <212603.patch.8c3ca2627c60@nixpkgs.nixlore.dev>
References: <212603@nixpkgs.nixlore.dev> <212603.patch.8c3ca2627c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212603#discussion_r1095382112
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/scriv/default.nix b/pkgs/applications/version-management/scriv/default.nix
> @@ -0,0 +1,57 @@
> +{ lib
> +, python3

use `python3Packages` instead of `python3.pkgs` (This gives us some benefit regarding splicing, the nixpkgs magic for cross compilation)

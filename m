From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osh-tool: init at 0.2.0
Date: Sat, 22 Oct 2022 03:54:01 +0000
Message-ID: <197076.rc1002323091@nixpkgs.nixlore.dev>
In-Reply-To: <197076.patch.324db8c9dec4@nixpkgs.nixlore.dev>
References: <197076@nixpkgs.nixlore.dev> <197076.patch.324db8c9dec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197076#discussion_r1002323091
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
> @@ -58,6 +58,8 @@ lib.makeScope newScope (self:
>  
>      regex = callPackage ../development/nim-packages/regex { };
>  
> +    result = callPackage ../development/nim-packages/nim-result { };

This patch is out of place.

When you include an expression in Nixpkgs, you include a file for it (in the case, `development/nim-packages/nim-result`), and also the handle (the line above) in _the same Git commit_.

Please split this commit and fix the others accordingly.

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osh-tool: init at 0.2.0
Date: Sat, 22 Oct 2022 03:56:40 +0000
Message-ID: <197076.rc1002323385@nixpkgs.nixlore.dev>
In-Reply-To: <197076.rc1002323091@nixpkgs.nixlore.dev>
References: <197076@nixpkgs.nixlore.dev> <197076.rc1002323091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197076#discussion_r1002323385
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

Indeed, do like you did in osh-tool itself.

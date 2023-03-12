From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nimdow: init at 0.7.36
Date: Sun, 12 Mar 2023 13:50:49 +0000
Message-ID: <220706.rc1133259438@nixpkgs.nixlore.dev>
In-Reply-To: <220706.rc1133257739@nixpkgs.nixlore.dev>
References: <220706@nixpkgs.nixlore.dev> <220706.rc1133257739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220706#discussion_r1133259438
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
> @@ -37,7 +38,8 @@ lib.makeScope newScope (self:
>      frosty = callPackage ../development/nim-packages/frosty { };
>  
>      getdns = callPackage ../development/nim-packages/getdns {
> -      inherit (pkgs) getdns; };
> +      inherit (pkgs) getdns;
> +    };

pushed fix.

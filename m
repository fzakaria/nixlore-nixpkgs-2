From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reason-shell: init at 0.3.10
Date: Sun, 06 Aug 2023 18:16:44 +0000
Message-ID: <247553.rc1285248079@nixpkgs.nixlore.dev>
In-Reply-To: <247553.patch.067edf92e5e1@nixpkgs.nixlore.dev>
References: <247553@nixpkgs.nixlore.dev> <247553.patch.067edf92e5e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247553#discussion_r1285248079
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12375,6 +12375,8 @@ with pkgs;
>  
>    re-isearch = callPackage ../applications/search/re-isearch { };
>  
> +  reason-shell = callPackage ../tools/misc/reason-shell { };

https://github.com/NixOS/rfcs/pull/140 was merged already. Nonetheless, and in light of https://github.com/NixOS/rfcs/pull/146, I believe this pertains to `applications/science/misc`.

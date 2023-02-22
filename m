From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lvm2: 2.03.18 -> 2.03.19
Date: Wed, 22 Feb 2023 09:12:28 +0000
Message-ID: <217602.rc1114037582@nixpkgs.nixlore.dev>
In-Reply-To: <217602@nixpkgs.nixlore.dev>
References: <217602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217602#discussion_r1114037582
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -934,6 +934,7 @@ mapAliases ({
>    lua5_sec = throw "'lua5_sec' has been renamed to/replaced by 'luaPackages.luasec'"; # Converted to throw 2022-02-22
>    lumo = throw "lumo has been removed: abandoned by upstream"; # Added 2022-04-25
>    lumpy = throw "lumpy has been removed from nixpkgs, as it is stuck on python2"; # Added 2022-01-12
> +  lvm2-2_02 = lvm2;

That lvm2 was only used to give a lvm in the static case, I doubt anyone has been adding `lvm2-2_02` explicitly.

I'd drop it alltogether without creating an alias.

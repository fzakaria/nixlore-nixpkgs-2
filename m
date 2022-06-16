From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unity3d: Remove
Date: Thu, 16 Jun 2022 21:16:38 +0000
Message-ID: <177918.rc899528555@nixpkgs.nixlore.dev>
In-Reply-To: <177918.rc899469032@nixpkgs.nixlore.dev>
References: <177918@nixpkgs.nixlore.dev> <177918.rc899469032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177918#discussion_r899528555
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1412,6 +1412,7 @@ mapAliases ({
>    ultrastardx-beta = throw "'ultrastardx-beta' has been renamed to/replaced by 'ultrastardx'"; # Converted to throw 2022-02-22
>    unicorn-emu = unicorn; # Added 2020-10-29
>    unifiStable = unifi6; # Added 2020-12-28
> +  unity3d = throw "'unity3d' is unmaintained, has seen no updates in years and depends on deprecated GTK2"; # Added 2022-06-16

The way it is written, it looks like "a deprecated release of GTK2", rather than "GTK2, a deprecated library".

But I will not complain. Next months those aliases will be removed.

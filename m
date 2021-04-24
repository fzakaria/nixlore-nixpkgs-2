From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add further SystemCallFilters
Date: Sat, 24 Apr 2021 16:48:02 +0000
Message-ID: <120530.rc619681734@nixpkgs.nixlore.dev>
In-Reply-To: <120530.rc619675475@nixpkgs.nixlore.dev>
References: <120530@nixpkgs.nixlore.dev> <120530.rc619675475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120530#discussion_r619681734
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -68,7 +68,6 @@ let
>      PrivateMounts = true;
>      # System Call Filtering
>      SystemCallArchitectures = "native";
> -    SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @module @mount @obsolete @reboot @resources @setuid @swap";

Update PR.

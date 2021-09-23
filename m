From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: wrap in a separate derivation
Date: Thu, 23 Sep 2021 12:29:40 +0000
Message-ID: <137861.rc714745501@nixpkgs.nixlore.dev>
In-Reply-To: <137861.rc714743779@nixpkgs.nixlore.dev>
References: <137861@nixpkgs.nixlore.dev> <137861.rc714743779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137861#discussion_r714745501
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-index/wrapper.nix b/pkgs/tools/package-management/nix-index/wrapper.nix
> @@ -0,0 +1,19 @@
> +{ lib, symlinkJoin, nix-index-unwrapped, makeWrapper, nix }:
> +
> +if nix == null then nix-index-unwrapped else

Fair

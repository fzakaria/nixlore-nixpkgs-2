From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.importApply: init
Date: Fri, 30 Aug 2024 08:03:06 +0000
Message-ID: <230588.rc1738160085@nixpkgs.nixlore.dev>
In-Reply-To: <230588.rc1737180716@nixpkgs.nixlore.dev>
References: <230588@nixpkgs.nixlore.dev> <230588.rc1737180716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230588#discussion_r1738160085
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1204,6 +1204,48 @@ let
> [...]
> +        { lib, config, ... }:
> +        {
> +          options = ...;
> +          config = ... bar ...;
> +        }
> +
> +  */
> +  importApply =

I've picked the latter, and edited the doc. Here's the relevant diff: https://github.com/NixOS/nixpkgs/compare/95e788d33b50aedbff158132157ed565b6b8c525..df67f1f

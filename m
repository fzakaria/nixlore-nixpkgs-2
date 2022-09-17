From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sat, 17 Sep 2022 16:20:22 +0000
Message-ID: <191171.rc973602980@nixpkgs.nixlore.dev>
In-Reply-To: <191171.patch.0ada9fff8a86@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.patch.0ada9fff8a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r973602980
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -113,8 +113,20 @@ rec {
>        name
>      , # Description of the type, defined recursively by embedding the wrapped type if any.
>        description ? null
> -    , # Function applied to each definition that should return true if
> +    , # ☠ DO NOT USE WITHOUT KNOWING WHAT YOU ARE DOING ☠

The skulls seem a bit excessive. If it's that bad, we should rename the function to something like `shallowCheck`.

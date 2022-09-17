From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sat, 17 Sep 2022 21:41:55 +0000
Message-ID: <191171.rc973631382@nixpkgs.nixlore.dev>
In-Reply-To: <191171.rc973602980@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.rc973602980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r973631382
X-GitHub-Login: piegamesde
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

IMO it is, but I don't trust myself in renaming that function safely. But I'll remove the emoji while keeping the rest of the warning message.

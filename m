From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Wed, 21 Jun 2023 13:16:16 +0000
Message-ID: <185825.rc1236988314@nixpkgs.nixlore.dev>
In-Reply-To: <185825.rc1235262784@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.rc1235262784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r1236988314
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/generic.nix b/pkgs/games/fteqw/generic.nix
> @@ -0,0 +1,55 @@
> [...]
> +, buildInputs
> +, nativeBuildInputs ? []
> +, postFixup ? ""
> +, description
> +, ... }@args:
> +
> +with args;
> +

I've removed it entirely. It turns out to not be needed at all.

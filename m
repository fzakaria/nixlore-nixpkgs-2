From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engage: install shell completions
Date: Sat, 29 Jul 2023 23:16:26 +0000
Message-ID: <246090.rc1278459123@nixpkgs.nixlore.dev>
In-Reply-To: <246090.patch.cb4c6f051510@nixpkgs.nixlore.dev>
References: <246090@nixpkgs.nixlore.dev> <246090.patch.cb4c6f051510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246090#discussion_r1278459123
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/engage/default.nix b/pkgs/tools/misc/engage/default.nix
> @@ -1,4 +1,5 @@
>  { lib
> +, pkgs

Is this necessary for `installShellFiles`?

It shoulf be fine adding it as an input here.

From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: use originalSrc for nixpkgs-update bot
Date: Sat, 17 Sep 2022 21:53:35 +0000
Message-ID: <191354.rc973632311@nixpkgs.nixlore.dev>
In-Reply-To: <191354.rc973632302@nixpkgs.nixlore.dev>
References: <191354@nixpkgs.nixlore.dev> <191354.rc973632302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191354#discussion_r973632311
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
> @@ -185,6 +185,8 @@ rec {
>        # retain a reference to the base
>        passthru = unresholved.passthru // {
>          unresholved = unresholved;
> +        # fallback attr for update bot to query our src
> +        originalSrc = unresholved.src;

Not needed for this PR though.

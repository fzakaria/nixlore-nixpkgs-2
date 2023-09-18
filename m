From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 18 Sep 2023 12:09:22 +0000
Message-ID: <244941.rc1328628537@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1305969510@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1305969510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1328628537
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,998 +1,197 @@
> [...]
> +  inherit (lib) mkOption types mdDoc literalExpression;
>  
>    cfg = config.services.hedgedoc;
>  
>    # 21.03 will not be an official release - it was instead 21.05.  This
>    # versionAtLeast statement remains set to 21.03 for backwards compatibility.
>    # See https://github.com/NixOS/nixpkgs/pull/108899 and
>    # https://github.com/NixOS/rfcs/blob/master/rfcs/0080-nixos-release-schedule.md.

Do you mind if we do that in another PR? I think the current PR is quite ready in the current state, with a minimal amount of backwards compatibility breakage.

From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Wed, 12 Jul 2023 19:16:13 +0000
Message-ID: <243062.rc1261627943@nixpkgs.nixlore.dev>
In-Reply-To: <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1261627943
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
> @@ -23,6 +23,14 @@ $ nix-shell
> [...]
> +## devmode {#sec-devmode}
> +
> +The shell in the manual source directory makes available a command, `devmode`.
> +It is a daemon, that:
> +1. watches the manual's source for changes and when they occur — rebuilds
> +2. HTTP serves the manual, injecting a script that triggers reload on changes
> +3. opens the manual in the default browser
> +

this should also be documented for nixos, not split its docs out into an unrelated pr.

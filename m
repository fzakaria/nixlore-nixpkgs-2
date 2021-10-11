From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Mon, 11 Oct 2021 18:57:45 +0000
Message-ID: <100057.rc726505205@nixpkgs.nixlore.dev>
In-Reply-To: <100057.patch.b4032404b876@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev> <100057.patch.b4032404b876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r726505205
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -18,6 +18,9 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - Activation scripts can now opt int to be run when running `nixos-rebuild dry-activate` and detect the dry activation by reading `$NIXOS_ACTION`.
>    This allows activation scripts to output what they would change if the activation was really run.
> +
> +- KDE Plasma now finally works on Wayland.

This cut the original paragraph. The line below `The users/modules activation script supports this and outputs some of is actions` continues the paragraph above about activation scripts, not about KDE.

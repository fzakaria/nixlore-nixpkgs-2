From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Mon, 13 Mar 2023 23:59:04 +0000
Message-ID: <202408.rc1134731983@nixpkgs.nixlore.dev>
In-Reply-To: <202408.patch.f5470fefa9bf@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev> <202408.patch.f5470fefa9bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#discussion_r1134731983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -48,6 +48,8 @@ let
>      # User and group
>      User = cfg.user;
>      Group = cfg.group;
> +    # Working directory

We don't need to repeat the actual code in a comment. Similar existing comments should be dropped, too.

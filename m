From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/mastodon:_replace_mastodon-env_with_a_pro?= =?utf-8?q?per_wrapper_mastodon-t=E2=80=A6?=
Date: Thu, 01 Dec 2022 13:18:44 +0000
Message-ID: <203825.rc1037097181@nixpkgs.nixlore.dev>
In-Reply-To: <203825.patch.6e845a849179@nixpkgs.nixlore.dev>
References: <203825@nixpkgs.nixlore.dev> <203825.patch.6e845a849179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203825#discussion_r1037097181
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -92,12 +92,18 @@ let
>        ] else []
>      ) env))));
>  
> -  mastodonEnv = pkgs.writeShellScriptBin "mastodon-env" ''
> +  mastodonTootctl = pkgs.writeShellScriptBin "mastodon-tootctl" ''

It would be nice at some point to have a generic trivial builder for such scripts.

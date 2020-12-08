From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.14.1 -> 4.0.4
Date: Tue, 08 Dec 2020 07:03:48 +0000
Message-ID: <105983.rc538084406@nixpkgs.nixlore.dev>
In-Reply-To: <105983.rc537973573@nixpkgs.nixlore.dev>
References: <105983@nixpkgs.nixlore.dev> <105983.rc537973573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105983#discussion_r538084406
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -14,16 +14,53 @@ let
> [...]
> +      "services"
> +      "piwik"
> +      "nginx"
> +    ] [
> +      "services"
> +      "matomo"
> +      "nginx"
> +    ])

that one specifically is what I had in mind when I made my comment about lists. :smile:  I think nixpkgs-fmt did half of them and it was somehow worse so I did the rest so it wouldn't keep messing with it ( and that's how lists are supposed to be anyway but the reasoning probably doesn't matter here so :| ) I switched nixops-digitalocean to nixfmt since [lol](https://github.com/Kiwi/lol-nix-formatter) I found that one by accident there are a lot more in nixpkgs that it will rewrite every time. ...which seems problematic if it's meant to be put in git hooks? idk

ANYWAY I'll do something about that one and I'll see about release notes too. then I can check the documentation box for once.

From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mattermost: add preferNixConfig option, plugin support, and tests
Date: Fri, 09 Jul 2021 01:08:03 +0000
Message-ID: <119200.rc666606503@nixpkgs.nixlore.dev>
In-Reply-To: <119200.rc664866252@nixpkgs.nixlore.dev>
References: <119200@nixpkgs.nixlore.dev> <119200.rc664866252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119200#discussion_r666606503
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -77,6 +157,16 @@ in
>          '';
>        };
>  
> +      preferNixConfig = mkOption {

You used to lose all the settings if you disabled mutable configs entirely. This provides an intermediate option.

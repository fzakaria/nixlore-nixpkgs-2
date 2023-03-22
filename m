From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: disable updater by default
Date: Wed, 22 Mar 2023 19:06:34 +0000
Message-ID: <222269.rc1145285149@nixpkgs.nixlore.dev>
In-Reply-To: <222269.rc1142873622@nixpkgs.nixlore.dev>
References: <222269@nixpkgs.nixlore.dev> <222269.rc1142873622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222269#discussion_r1145285149
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -365,6 +365,8 @@ in
>      ];
>  
>      services.gitea.settings = {
> +      "cron.update_checker".ENABLED = false;
> +

I agree with your reasoning, hence, I am in favor of mkDefault.

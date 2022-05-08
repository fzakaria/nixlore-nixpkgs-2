From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Sun, 08 May 2022 17:25:07 +0000
Message-ID: <153481.rc867519904@nixpkgs.nixlore.dev>
In-Reply-To: <153481.patch.0f63bd3ba84c@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev> <153481.patch.0f63bd3ba84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#discussion_r867519904
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird-lg.nix b/nixos/modules/services/networking/bird-lg.nix
> @@ -0,0 +1,271 @@
> [...]
> +            type = types.str;
> +            default = "all";
> +            description = "URL of 'All servers' button.";
> +          };
> +
> +        };
> +
> +        # Documentation : https://github.com/xddxdd/bird-lg-go#frontend

This link could also be in the description to make it easier for the user. Similar to this maybe https://github.com/NixOS/nixpkgs/blob/913ba2a3ccd9b9595ffe79c44df2c2cc64d58ae6/nixos/modules/services/games/asf.nix#L135

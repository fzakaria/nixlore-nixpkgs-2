From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.14.1 -> 4.0.4
Date: Tue, 08 Dec 2020 01:57:23 +0000
Message-ID: <105983.rc537973573@nixpkgs.nixlore.dev>
In-Reply-To: <105983.patch.20f162fcf309@nixpkgs.nixlore.dev>
References: <105983@nixpkgs.nixlore.dev> <105983.patch.20f162fcf309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105983#discussion_r537973573
X-GitHub-Login: aanderse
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

I can't emphasize enough how in my opinion the formatting in this block is **not** an improvement :confused: 

To be clear, though, the rest of the file is fine... again, in **my** opinion :smile:

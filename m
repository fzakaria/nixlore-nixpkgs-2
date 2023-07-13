From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keyd: add support for multiple configuration in different files
Date: Thu, 13 Jul 2023 18:17:25 +0000
Message-ID: <243271.rc1262913627@nixpkgs.nixlore.dev>
In-Reply-To: <243271.rc1262785470@nixpkgs.nixlore.dev>
References: <243271@nixpkgs.nixlore.dev> <243271.rc1262785470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243271#discussion_r1262913627
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -35,24 +32,64 @@ in
> [...]
> +            ids = [ "*" ];
> +            settings = {
> +              main = {
> +                capslock = "overload(control, esc)";
> +              };
> +            };
> +          };
> +          external_keyboard = {

This is just an example and this name affects the file name (`external_keyboard.conf`) so I don't think it really matters :)

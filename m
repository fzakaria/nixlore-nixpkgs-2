From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] homeassistant: 0.111.4 -> 0.112.3
Date: Wed, 01 Jul 2020 21:29:29 +0000
Message-ID: <91958.rc448626200@nixpkgs.nixlore.dev>
In-Reply-To: <91958.patch.7e8b36ea7910@nixpkgs.nixlore.dev>
References: <91958@nixpkgs.nixlore.dev> <91958.patch.7e8b36ea7910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91958#discussion_r448626200
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -320,7 +320,7 @@
>      "hangouts" = ps: with ps; [ ]; # missing inputs: hangups
>      "harman_kardon_avr" = ps: with ps; [ ]; # missing inputs: hkavr
>      "harmony" = ps: with ps; [ aioharmony];
> -    "hassio" = ps: with ps; [ aiohttp-cors sqlalchemy]; # missing inputs: home-assistant-frontend

Please generate this file using the latest `update.py`. This version is missing transitive dependencies.

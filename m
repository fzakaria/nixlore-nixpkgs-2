From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] homeassistant: 0.111.4 -> 0.112.3
Date: Thu, 02 Jul 2020 03:41:16 +0000
Message-ID: <91958.rc448730734@nixpkgs.nixlore.dev>
In-Reply-To: <91958.rc448626200@nixpkgs.nixlore.dev>
References: <91958@nixpkgs.nixlore.dev> <91958.rc448626200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91958#discussion_r448730734
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -320,7 +320,7 @@
>      "hangouts" = ps: with ps; [ ]; # missing inputs: hangups
>      "harman_kardon_avr" = ps: with ps; [ ]; # missing inputs: hkavr
>      "harmony" = ps: with ps; [ aioharmony];
> -    "hassio" = ps: with ps; [ aiohttp-cors sqlalchemy]; # missing inputs: home-assistant-frontend

This is in fact the latest version of parse-requirements.py:
```
commit d9068791d9be53a510fcd40f7379ace6fa4a12f7
Author: Jörg Thalheim <joerg@thalheim.io>
Date:   Sun Jun 21 16:07:30 2020 +0100

    home-assistant: also collect after_dependencies
```

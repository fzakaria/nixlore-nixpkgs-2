From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] esphome: remove dotlambda from maintainers
Date: Tue, 04 May 2021 12:29:53 +0000
Message-ID: <121672.rc625738968@nixpkgs.nixlore.dev>
In-Reply-To: <121672.rc625737690@nixpkgs.nixlore.dev>
References: <121672@nixpkgs.nixlore.dev> <121672.rc625737690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121672#discussion_r625738968
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
> @@ -49,6 +49,6 @@ in python.pkgs.buildPythonApplication rec {
>      description = "Make creating custom firmwares for ESP32/ESP8266 super easy";
>      homepage = "https://esphome.io/";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ dotlambda globin elseym ];
> +    maintainers = with maintainers; [ globin elseym ];

Are you still interested in maintaining esphome @globin?

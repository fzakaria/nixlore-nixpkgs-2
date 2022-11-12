From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.asyncio-mqtt: 0.13.0 -> 0.14.0, python310Packages.aiomysensors: 0.3.2 -> 0.3.3
Date: Sat, 12 Nov 2022 17:38:35 +0000
Message-ID: <200902.rc1020787045@nixpkgs.nixlore.dev>
In-Reply-To: <200902.patch.65967fa684f4@nixpkgs.nixlore.dev>
References: <200902@nixpkgs.nixlore.dev> <200902.patch.65967fa684f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200902#discussion_r1020787045
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncio_mqtt/default.nix b/pkgs/development/python-modules/asyncio_mqtt/default.nix
> @@ -3,30 +3,39 @@
> [...]
>    propagatedBuildInputs = [
>      paho-mqtt
>    ] ++ lib.optionals (pythonOlder "3.10") [
>      typing-extensions
>    ];
>  
> -  # Module will have tests starting with > 0.13.0
> +  # Module will have tests starting with > 0.14.0

Needs work.

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pytwitchapi: init at 2.3.2
Date: Sat, 14 Aug 2021 16:08:38 +0000
Message-ID: <133871.rc688949408@nixpkgs.nixlore.dev>
In-Reply-To: <133871@nixpkgs.nixlore.dev>
References: <133871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133871#discussion_r688949408
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyTwitchAPI/default.nix b/pkgs/development/python-modules/pyTwitchAPI/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  doChecks = false;
> +
> +  pythonImportsCheck = [ "aiohttp" "dateutil" "requests" "twitchAPI" "websockets" ];
> +
> +  meta = with lib; {
> +    description = "A Python 3.7 implementation of the Twitch API and its Webhook";

According to the `setup.py` file.

```suggestion
    description = "Python implementation of the Twitch Helix API, its webhook and PubSub";
```

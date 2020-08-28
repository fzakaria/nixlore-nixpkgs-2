From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: 0.114.3 -> 0.114.4, also: samsungtv and ipp integration init/update
Date: Fri, 28 Aug 2020 22:47:38 +0000
Message-ID: <96570.rc479564625@nixpkgs.nixlore.dev>
In-Reply-To: <96570.patch.748a4151d3d5@nixpkgs.nixlore.dev>
References: <96570@nixpkgs.nixlore.dev> <96570.patch.748a4151d3d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96570#discussion_r479564625
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -683,7 +683,7 @@
>      "safe_mode" = ps: with ps; [ aiohttp-cors hass-nabucasa]; # missing inputs: home-assistant-frontend
>      "saj" = ps: with ps; [ ]; # missing inputs: pysaj
>      "salt" = ps: with ps; [ ]; # missing inputs: saltbox
> -    "samsungtv" = ps: with ps; [ ]; # missing inputs: samsungctl[websocket] samsungtvws[websocket]
> +    "samsungtv" = ps: with ps; [ samsungctl samsungtvws];

nit
```suggestion
    "samsungtv" = ps: with ps; [ samsungctl samsungtvws ];
```

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] home-assistant: 2022.11.5 -> 2022.12.0
Date: Thu, 15 Dec 2022 06:16:10 +0000
Message-ID: <205071.rc1049252667@nixpkgs.nixlore.dev>
In-Reply-To: <205071.rc1042803306@nixpkgs.nixlore.dev>
References: <205071@nixpkgs.nixlore.dev> <205071.rc1042803306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205071#discussion_r1049252667
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -1275,7 +1348,8 @@
>        pyheos
>      ];
>      "here_travel_time" = ps: with ps; [
> -      herepy
> +    ]; # missing inputs: here_routing here_transit

https://github.com/NixOS/nixpkgs/pull/206192

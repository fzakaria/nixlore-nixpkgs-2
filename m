From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] home-assistant: 2022.11.5 -> 2022.12.0
Date: Thu, 08 Dec 2022 00:18:05 +0000
Message-ID: <205071.rc1042803306@nixpkgs.nixlore.dev>
In-Reply-To: <205071.patch.211d1a964ec2@nixpkgs.nixlore.dev>
References: <205071@nixpkgs.nixlore.dev> <205071.patch.211d1a964ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205071#discussion_r1042803306
X-GitHub-Login: mweinelt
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

cc @dotlambda

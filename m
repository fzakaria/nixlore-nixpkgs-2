From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-canary: 0.0.135 -> 0.0.136
Date: Fri, 15 Jul 2022 14:40:28 +0000
Message-ID: <181545.rc922233343@nixpkgs.nixlore.dev>
In-Reply-To: <181545.patch.678421766322@nixpkgs.nixlore.dev>
References: <181545@nixpkgs.nixlore.dev> <181545.patch.678421766322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181545#discussion_r922233343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -30,7 +30,7 @@ let
>        canary = fetchurl {
>          url =
>            "https://dl-canary.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";

```suggestion
        url = "https://dl-canary.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
```

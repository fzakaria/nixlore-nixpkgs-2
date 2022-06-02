From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] sourcehut : fixes and updates
Date: Thu, 02 Jun 2022 10:34:46 +0000
Message-ID: <173678.rc887809700@nixpkgs.nixlore.dev>
In-Reply-To: <173678.patch.d9863a27fe41@nixpkgs.nixlore.dev>
References: <173678@nixpkgs.nixlore.dev> <173678.patch.d9863a27fe41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173678#discussion_r887809700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -1124,6 +1134,11 @@ in
>          timerConfig.OnCalendar = ["daily"];
>          timerConfig.AccuracySec = "1h";
>        };
> +      extraServices.hgsrht-api = {
> +        serviceConfig.Restart = "always";
> +        serviceConfig.RestartSec = "2s";

```suggestion
        serviceConfig.RestartSec = "5s";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inboxer: remove
Date: Tue, 01 Dec 2020 21:34:03 +0000
Message-ID: <105613.rc533735617@nixpkgs.nixlore.dev>
In-Reply-To: <105613.patch.b28ea24a868f@nixpkgs.nixlore.dev>
References: <105613@nixpkgs.nixlore.dev> <105613.patch.b28ea24a868f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105613#discussion_r533735617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -220,6 +220,7 @@ mapAliases ({
>    icedtea8_web = adoptopenjdk-icedtea-web; # added 2019-08-21
>    icedtea_web = adoptopenjdk-icedtea-web; # added 2019-08-21
>    idea = jetbrains; # added 2017-04-03
> +  inboxer = throw ''inboxer has been removed as it is no longer maintained and no longer works as Google shut down the inbox service this package wrapped.'';

```suggestion
  inboxer = throw "inboxer has been removed as it is no longer maintained and no longer works as Google shut down the inbox service this package wrapped.";
```

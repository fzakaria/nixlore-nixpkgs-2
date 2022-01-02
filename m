From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Remove applications that depend on python2Packages
Date: Sun, 02 Jan 2022 09:52:27 +0000
Message-ID: <153151.rc777188777@nixpkgs.nixlore.dev>
In-Reply-To: <153151.patch.15f577daaa2b@nixpkgs.nixlore.dev>
References: <153151@nixpkgs.nixlore.dev> <153151.patch.15f577daaa2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153151#discussion_r777188777
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -296,7 +296,7 @@ in
>        infinoted = 264;
>        sickbeard = 265;
>        headphones = 266;
> -      couchpotato = 267;
> +      # couchpotato = 267; # unused, remove 2022-01-01

```suggestion
      # couchpotato = 267; # unused, removed 2022-01-01
```

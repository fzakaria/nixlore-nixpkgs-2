From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Fri, 15 Jan 2021 22:13:04 +0000
Message-ID: <109477.rc558620134@nixpkgs.nixlore.dev>
In-Reply-To: <109477.patch.75326dbecd58@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev> <109477.patch.75326dbecd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#discussion_r558620134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -116,6 +116,9 @@ mapAliases ({
>    cv = progress; # added 2015-09-06
>    d1x_rebirth = dxx-rebirth; # added 2018-04-25
>    d2x_rebirth = dxx-rebirth; # added 2018-04-25
> +  dart_dev = throw "Non-stable versions of Dart have been removed."; # added 2020-01-15
> +  dart_old = dart; # added 2020-01-15

Wouldn't this upgrade the dart version? Not sure if we want this.

From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 20.0.8 -> 20.1.3
Date: Sun, 12 Jul 2020 16:34:15 +0000
Message-ID: <92977.rc453337292@nixpkgs.nixlore.dev>
In-Reply-To: <92977.patch.5b10687a10bd@nixpkgs.nixlore.dev>
References: <92977@nixpkgs.nixlore.dev> <92977.patch.5b10687a10bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92977#discussion_r453337292
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -31,7 +31,7 @@ with stdenv.lib;
>  let
>    # Release calendar: https://www.mesa3d.org/release-calendar.html
>    # Release frequency: https://www.mesa3d.org/releasing.html#schedule
> -  version = "20.0.8"; # Update only to the final (last planned) release (i.e. X.Y.MAX)?
> +  version = "20.1.3"; # Update only to the final (last planned) release (i.e. X.Y.MAX)?

```suggestion
  version = "20.1.3";
```

I thought this **might** make sense but I do now think it's actually a bad idea (since #92807 is already the first reported bug that is fixed with the next feature release and feature releases will most likely often include fixes that won't get backported, especially to an EOL release).

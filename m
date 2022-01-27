From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomboy: remove
Date: Thu, 27 Jan 2022 13:05:13 +0000
Message-ID: <156979.rc793585474@nixpkgs.nixlore.dev>
In-Reply-To: <156979.patch.616e6b1e84d0@nixpkgs.nixlore.dev>
References: <156979@nixpkgs.nixlore.dev> <156979.patch.616e6b1e84d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156979#discussion_r793585474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1030,6 +1030,7 @@ mapAliases ({
>    tftp_hpa = tftp-hpa; # added 2015-04-03
>    timescale-prometheus = promscale; # added 2020-09-29
>    timetable = throw "timetable has been removed, as the upstream project has been abandoned"; # added 2021-09-05
> +  tomboy = throw "tomboy is not actively developed anymore and was removed, request packaging tomboy-ng"; # added 2022-01-27

```suggestion
  tomboy = throw "tomboy is not actively developed anymore and was removed."; # added 2022-01-27
```
it is very unlikely that this ever gets updated when tomboy-ng is introduced.

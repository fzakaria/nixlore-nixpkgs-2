From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ec2instanceconnectcli: init at 1.0.2
Date: Sat, 23 Jan 2021 21:44:29 +0000
Message-ID: <110629.rc563203116@nixpkgs.nixlore.dev>
In-Reply-To: <110629.rc563200887@nixpkgs.nixlore.dev>
References: <110629@nixpkgs.nixlore.dev> <110629.rc563200887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110629#discussion_r563203116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -139,6 +139,7 @@ mapAliases ({
>    draftsight = throw "draftsight has been removed, no longer available as freeware"; # added 2020-08-14
>    dvb_apps = throw "dvb_apps has been removed."; # added 2020-11-03
>    dwarf_fortress = dwarf-fortress; # added 2016-01-23
> +  ec2instanceconnectcli = python3Packages.ec2instanceconnectcli; # added 2021-01-23

This is not really an alias per see. Everything written in aliases.nix is marked for deprecation and can't be used in other packages inputs.

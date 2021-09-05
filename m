From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: rename openmpt123 to libopenmpt to match the name in other distros
Date: Sun, 05 Sep 2021 01:32:57 +0000
Message-ID: <136735.rc702349343@nixpkgs.nixlore.dev>
In-Reply-To: <136735.patch.347caa977514@nixpkgs.nixlore.dev>
References: <136735@nixpkgs.nixlore.dev> <136735.patch.347caa977514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136735#discussion_r702349343
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -570,6 +570,7 @@ mapAliases ({
>    openisns = open-isns; # added 2020-01-28
>    openjpeg_1 = throw "openjpeg_1 has been removed, use openjpeg_2 instead"; # added 2021-01-24
>    openjpeg_2 = openjpeg; # added 2021-01-25
> +  openmtp123 = libopenmpt; # added 2021-09-05

Sorry I missed this.

```suggestion
  openmpt123 = libopenmpt; # added 2021-09-05
```

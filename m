From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Remove applications that depend on python2Packages (Part 2)
Date: Wed, 12 Jan 2022 19:33:32 +0000
Message-ID: <154697.rc783385424@nixpkgs.nixlore.dev>
In-Reply-To: <154697.patch.3c0752dbe0b6@nixpkgs.nixlore.dev>
References: <154697@nixpkgs.nixlore.dev> <154697.patch.3c0752dbe0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154697#discussion_r783385424
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -301,6 +305,7 @@ mapAliases ({
>    gdb-multitarget = gdb; # added 2017-11-13
>    gdk_pixbuf = gdk-pixbuf; # added 2019-05-22
>    gettextWithExpat = gettext; # 2016-02-19
> +  getmail = throw "getmail was has been removed from nixpkgs, migrate to getmail6."; # added 2022-01-12

```suggestion
  getmail = throw "getmail has been removed from nixpkgs, migrate to getmail6."; # added 2022-01-12
```

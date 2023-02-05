From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/nixos: prefer the verb 'log in'
Date: Sun, 05 Feb 2023 13:51:00 +0000
Message-ID: <214616.rc1096704119@nixpkgs.nixlore.dev>
In-Reply-To: <214616.patch.d1882c2a7afc@nixpkgs.nixlore.dev>
References: <214616@nixpkgs.nixlore.dev> <214616.patch.d1882c2a7afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214616#discussion_r1096704119
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/xfce.chapter.md b/nixos/doc/manual/configuration/xfce.chapter.md
> @@ -54,4 +54,4 @@ run this command to do the same thing.
>  $ xfconf-query -c xfce4-session -p /compat/LaunchGNOME -s true
>  ```
>  
> -A log-out and re-log will be needed for this to take effect.
> +It is necessary to logout and login again for this to take effect.

Nitpicking the nitpick: ["login" is a noun, "log in" is a verb](http://www.notaverb.com/login).
```suggestion
It is necessary to log out and log in again for this to take effect.
```

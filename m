From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goimapnotify: Add darwin to platforms
Date: Sat, 01 Oct 2022 01:40:22 +0000
Message-ID: <193797.rc985021336@nixpkgs.nixlore.dev>
In-Reply-To: <193797.patch.b98cbca73176@nixpkgs.nixlore.dev>
References: <193797@nixpkgs.nixlore.dev> <193797.patch.b98cbca73176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193797#discussion_r985021336
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/goimapnotify/default.nix b/pkgs/tools/networking/goimapnotify/default.nix
> @@ -24,7 +24,7 @@ buildGoModule rec {
>        "Execute scripts on IMAP mailbox changes (new/deleted/updated messages) using IDLE";
>      homepage = "https://gitlab.com/shackra/goimapnotify";
>      license = licenses.gpl3Plus;
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

I think we  can remove this line, since by default `buildGoModule` set it to `go` platforms
```suggestion
```

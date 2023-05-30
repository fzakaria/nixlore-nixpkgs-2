From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release: before 23.05 final release
Date: Tue, 30 May 2023 14:41:24 +0000
Message-ID: <235011.rc1210390908@nixpkgs.nixlore.dev>
In-Reply-To: <235011.patch.b8c296280791@nixpkgs.nixlore.dev>
References: <235011@nixpkgs.nixlore.dev> <235011.patch.b8c296280791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235011#discussion_r1210390908
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/upgrading.chapter.md b/nixos/doc/manual/installation/upgrading.chapter.md
> @@ -114,5 +114,5 @@ the new generation contains a different kernel, initrd or kernel
>  modules. You can also specify a channel explicitly, e.g.
>  
>  ```nix
> -system.autoUpgrade.channel = https://nixos.org/channels/nixos-22.11;
> +system.autoUpgrade.channel = https://channels.nixos.org/nixos-23.05;

```suggestion
system.autoUpgrade.channel = "https://channels.nixos.org/nixos-23.05";
```

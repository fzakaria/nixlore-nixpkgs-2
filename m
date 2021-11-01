From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] NixOS: Document impurity issues with boot.binfmt.emulatedSystems
Date: Mon, 01 Nov 2021 21:30:07 +0000
Message-ID: <142778.rc740543393@nixpkgs.nixlore.dev>
In-Reply-To: <142778.patch.18f515bee79e@nixpkgs.nixlore.dev>
References: <142778@nixpkgs.nixlore.dev> <142778.patch.18f515bee79e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142778#discussion_r740543393
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
> @@ -248,7 +248,7 @@ in {
>          description = ''
>            List of systems to emulate. Will also configure Nix to
>            support your new systems.
> -          Be careful as a build can execute all emulated systems at the same time.
> +          Warning: the builder can execute all emulated systems within the same build, which introduces impurities in the case of cross compilation.
>            In case of cross compilation this introduces impurity.

```suggestion
```

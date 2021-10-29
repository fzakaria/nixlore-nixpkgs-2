From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] NixOS: Document impurity issues with boot.binfmt.emulatedSystems
Date: Fri, 29 Oct 2021 00:01:05 +0000
Message-ID: <142778.rc738850367@nixpkgs.nixlore.dev>
In-Reply-To: <142778.patch.18f515bee79e@nixpkgs.nixlore.dev>
References: <142778@nixpkgs.nixlore.dev> <142778.patch.18f515bee79e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142778#discussion_r738850367
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
> @@ -248,6 +248,8 @@ in {
>          description = ''
>            List of systems to emulate. Will also configure Nix to
>            support your new systems.
> +          Be careful nix build can execute all emulated systems at the same time.
> +          In case of cross compilation this can introduces impurity issues.

```suggestion
          In case of cross compilation this introduces impurity.
```
(Not a native speaker either)

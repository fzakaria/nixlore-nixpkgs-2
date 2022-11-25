From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rosetta: init module
Date: Fri, 25 Nov 2022 12:51:50 +0000
Message-ID: <202847.rc1032426237@nixpkgs.nixlore.dev>
In-Reply-To: <202847.r1194397093@nixpkgs.nixlore.dev>
References: <202847@nixpkgs.nixlore.dev> <202847.r1194397093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202847#discussion_r1032426237
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -355,6 +355,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  - A new module was added for the Saleae Logic device family, providing the options `hardware.saleae-logic.enable` and `hardware.saleae-logic.package`.
>  
> +- A new `virtualisation.rosetta` module was added to allow running `x86_64` binaries through [Rosetta](https://developer.apple.com/documentation/apple-silicon/about-the-rosetta-translation-environment) inside virtualised NixOS guests on Apple silicon. This feature works by default with [UTM](https://docs.getutm.app/).

```suggestion
- A new `virtualisation.rosetta` module was added to allow running `x86_64` binaries through [Rosetta](https://developer.apple.com/documentation/apple-silicon/about-the-rosetta-translation-environment) inside virtualised NixOS guests on Apple silicon. This feature works by default with the [UTM](https://docs.getutm.app/) virtualisation [package](https://search.nixos.org/packages?channel=22.11&show=utm&from=0&size=1&sort=relevance&type=packages&query=utm).```

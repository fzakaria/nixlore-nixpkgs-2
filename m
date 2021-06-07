From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/hydra: add doas for running as postgres
Date: Mon, 07 Jun 2021 16:40:26 +0000
Message-ID: <126086.rc646766890@nixpkgs.nixlore.dev>
In-Reply-To: <126086.patch.a930514891d6@nixpkgs.nixlore.dev>
References: <126086@nixpkgs.nixlore.dev> <126086.patch.a930514891d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126086#discussion_r646766890
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -14,10 +14,6 @@ In addition to numerous new and upgraded packages, this release has the followin
>    database updater from MaxMind. Available as
>    [services.geoipupdate](options.html#opt-services.geoipupdate.enable).
>  
> -* [sourcehut](https://sr.ht), a collection of tools useful for software
> -  development. Available as
> -  [services.sourcehut](options.html#opt-services.sourcehut.enable).
> -

Probably didn't intend to remove this, right?

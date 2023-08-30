From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modemmanager: support additional FCC unlock scripts
Date: Wed, 30 Aug 2023 09:55:00 +0000
Message-ID: <252283.rc1310012300@nixpkgs.nixlore.dev>
In-Reply-To: <252283.patch.0bfc763df22b@nixpkgs.nixlore.dev>
References: <252283@nixpkgs.nixlore.dev> <252283.patch.0bfc763df22b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252283#discussion_r1310012300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -936,9 +936,10 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
>  - The option
> -  [services.networking.networkmanager.enableFccUnlock](#opt-networking.networkmanager.enableFccUnlock)
> -  was added to support FCC unlock procedures. Since release 1.18.4, the ModemManager
> -  daemon no longer automatically performs the FCC unlock procedure by default. See
> +  [services.networking.networkmanager.enableBundledFccUnlockScripts](#opt-networking.networkmanager.enableBundledFccUnlockScripts)
> +  was added to support FCC unlock procedures.
> +  Since release 1.18.4, the ModemManager daemon no longer automatically performs
> +  the FCC unlock procedure by default. See

We shouldn't modify old release notes.

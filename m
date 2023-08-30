From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modemmanager: support additional FCC unlock scripts
Date: Wed, 30 Aug 2023 09:56:48 +0000
Message-ID: <252283.rc1310014676@nixpkgs.nixlore.dev>
In-Reply-To: <252283.rc1310012300@nixpkgs.nixlore.dev>
References: <252283@nixpkgs.nixlore.dev> <252283.rc1310012300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252283#discussion_r1310014676
X-GitHub-Login: jtojnar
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

This is required in order not to break link checker. But we probably should not change formatting. An maybe just unlink instead since that version lacks the option.

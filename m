From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manual: hardening: Fix disabled flags prose being in previous section
Date: Mon, 05 Jul 2021 18:26:41 +0000
Message-ID: <129328.rc664082344@nixpkgs.nixlore.dev>
In-Reply-To: <129328.patch.7cfaba911d8f@nixpkgs.nixlore.dev>
References: <129328@nixpkgs.nixlore.dev> <129328.patch.7cfaba911d8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129328#discussion_r664082344
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1125,9 +1125,13 @@ There are flags available to harden packages at compile or link-time. These can
>  
>  Both parameters take a list of flags as strings. The special `"all"` flag can be passed to `hardeningDisable` to turn off all hardening. These flags can also be used as environment variables for testing or development purposes.
>  
> +For more in-depth information on these hardening flags and hardening in general, refer to the [Debian Wiki](https://wiki.debian.org/Hardening), [Ubuntu Wiki](https://wiki.ubuntu.com/Security/Features), [Gentoo Wiki](https://wiki.gentoo.org/wiki/Project:Hardened), and the [Arch Wiki](https://wiki.archlinux.org/index.php/DeveloperWiki:Security).

The link to the arch wiki seems to be an old one, the page has been archived since.

From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Mon, 26 Dec 2022 21:47:47 +0000
Message-ID: <201907.rc1057350157@nixpkgs.nixlore.dev>
In-Reply-To: <201907.r1230232022@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.r1230232022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1057350157
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -47,6 +47,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The EC2 image module previously detected and activated swap-formatted instance store devices and partitions in stage-1 (initramfs). This behaviour has been removed. Users relying on this should provide their own implementation.
>  
> +- `fail2ban` module now follows RFC 42 for the jails definition.

We shouldn't expect release note readers to know what "RFC 42" is. This should say what options were added and what they allow, and optionally link to the RFC.

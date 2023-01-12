From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: don't solicit or accept ipv6 router advertisements if use static addresses
Date: Thu, 12 Jan 2023 00:30:47 +0000
Message-ID: <209045.rc1067591339@nixpkgs.nixlore.dev>
In-Reply-To: <209045.patch.0e9cb9fcfda1@nixpkgs.nixlore.dev>
References: <209045@nixpkgs.nixlore.dev> <209045.patch.0e9cb9fcfda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209045#discussion_r1067591339
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -102,6 +102,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `services.chronyd` is now started with additional systemd sandbox/hardening options for better security.
>  
> +- `services.dhcpcd` service now don't solicit or accept IPv6 Router Advertisements on interfaces with use static IPv6 addresses.

```suggestion
- `services.dhcpcd` service now don't solicit or accept IPv6 Router Advertisements on interfaces that use static IPv6 addresses.
```

From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/rl-2211: document nsncd option
Date: Thu, 27 Oct 2022 01:21:01 +0000
Message-ID: <197986.rc1006317745@nixpkgs.nixlore.dev>
In-Reply-To: <197986.patch.83807f3aaa4e@nixpkgs.nixlore.dev>
References: <197986@nixpkgs.nixlore.dev> <197986.patch.83807f3aaa4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197986#discussion_r1006317745
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -38,6 +38,17 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
>  
> +- `nscd` functionality, necessary to provide non-glibc-builtin NSS
> +  modules (such as `nss_systemd` or `nss_ldap`) can now be provided by
> +  `nsncd`, by setting `services.nscd.enableNsncd` to `true`.
> +
> +  The glibc-provided `nscd` daemon wasn't very reliable, and it was not fully
> +  possible to disable caching functionality, causing various issues and stuck
> +  lookups.

```suggestion
  The `nscd` daemon provided by glibc isn't very reliable, and it's not fully
  possible to disable caching functionality, causing various issues and failed
  lookups.
```

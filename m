From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-disk-image: documentation, UEFI variables recording, improved determinism
Date: Fri, 23 Dec 2022 16:05:00 +0000
Message-ID: <207038.rc1056451283@nixpkgs.nixlore.dev>
In-Reply-To: <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
References: <207038@nixpkgs.nixlore.dev> <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207038#discussion_r1056451283
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -74,6 +74,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `mastodon` now supports connection to a remote `PostgreSQL` database.
>  
> +- `nixos/lib/make-disk-image.nix` can now mutate EFI variables, run user-provided EFI firmware or variable templates, this is now extensively documented in the NixOS manual.

```suggestion
- `nixos/lib/make-disk-image.nix` can now mutate EFI variables, run user-provided EFI firmware or variable templates. This is now extensively documented in the NixOS manual.
```

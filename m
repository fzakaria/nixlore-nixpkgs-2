From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-bug: tweaks; git-bug-migration: init at 0.3.4
Date: Fri, 06 Jan 2023 14:56:48 +0000
Message-ID: <202095.rc1063502610@nixpkgs.nixlore.dev>
In-Reply-To: <202095.patch.2d6f90f6679c@nixpkgs.nixlore.dev>
References: <202095@nixpkgs.nixlore.dev> <202095.patch.2d6f90f6679c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202095#discussion_r1063502610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -42,6 +42,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `podman` now uses the `netavark` network stack. Users will need to delete all of their local containers, images, volumes, etc, by running `podman system reset --force` once before upgrading their systems.
>  
> +- `git-bug` has been updated to version 0.8.0, which includes backwards incompatible changes. The `git-bug-migration` package can be used to upgrade existing repositories.

Rather unusual to mention single packages.

```suggestion
- `git-bug` has been updated to at least version 0.8.0, which includes backwards incompatible changes. The `git-bug-migration` package can be used to upgrade existing repositories.
```

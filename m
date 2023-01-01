From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sun, 01 Jan 2023 01:29:24 +0000
Message-ID: <158486.rc1059694728@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r1059694728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -88,6 +88,18 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The `services.fwupd` module now allows arbitrary daemon settings to be configured in a structured manner ([`services.fwupd.daemonSettings`](#opt-services.fwupd.daemonSettings)).
>  
> +- As Singularity has renamed to [Apptainer](https://apptainer.org/news/community-announcement-20211130)
> +  to distinguish from [an un-renamed fork by Sylabs Inc.](https://apptainer.org/news/community-announcement-20211130),
> +  there are now two packages of Singularity/Apptainer:
> +  * `apptainer`: From `apptainer/apptainer`, which is the new repo after renaming. The import path is `github.com/apptainer/apptainer`
> +  * `singularity`: From `sylabs/singularity`, which is the fork by Sylabs Inc.. The import path is `github.com/sylabs/singularity`

import path is ambiguous

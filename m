From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86+: 5.01-coreboot-002 -> 6.00-beta2
Date: Fri, 03 Jun 2022 03:56:11 +0000
Message-ID: <176049.rc888589295@nixpkgs.nixlore.dev>
In-Reply-To: <176049.patch.8487b21ffbfa@nixpkgs.nixlore.dev>
References: <176049@nixpkgs.nixlore.dev> <176049.patch.8487b21ffbfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176049#discussion_r888589295
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -47,4 +47,7 @@ In addition to numerous new and upgraded packages, this release has the followin
>  * A new module was added for the Saleae Logic device family, providing the options `hardware.saleae-logic.enable` and `hardware.saleae-logic.package`.
>  * Matrix Synapse now requires entries in the `state_group_edges` table to be unique, in order to prevent accidentally introducing duplicate information (for example, because a database backup was restored multiple times). If your Synapse database already has duplicate rows in this table, this could fail with an error and require manual remediation.
>  
> +- memtest86+ was updated from 5.00-coreboot-002 to 6.00-beta2, and is now from upstream instead of coreboot as coreboot's

Added at the bottom instead of the middle as the other lines need changed anyway due to wrong style.

Opened #176052

From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proxmox-backup-client: 2.4.1 -> 3.0.1, some quality-of-life improvements
Date: Fri, 30 Jun 2023 15:43:58 +0000
Message-ID: <240559.rc1248014145@nixpkgs.nixlore.dev>
In-Reply-To: <240559.rc1246920590@nixpkgs.nixlore.dev>
References: <240559@nixpkgs.nixlore.dev> <240559.rc1246920590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240559#discussion_r1248014145
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/proxmox-backup-client/default.nix b/pkgs/applications/backup/proxmox-backup-client/default.nix
> @@ -37,9 +38,17 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      hash = "sha256-2YZtjbpYSbRk6rmpjKJeIO+V0YN5PrKsISONXMj4RG0=";
> +    })
> +    (fetchpatch {
> +      name = "0002-docs-drop-all-but-client-man-pages.patch";
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/0002-docs-drop-all-but-client-man-pages.patch?h=proxmox-backup-client&id=83a1f4dfcb04bd181b11954b1d9f5ddfcb72b3d0";
> +      hash = "sha256-oJKQs4SwJvX5Zd0/l/vVr66aPO7Y4AC8byJHg9t1IhY=";
> +    })
> +    ./0001-docs-Add-target-path-fixup-variable.patch

It off course isn't a blocker for the PR what I have people seen doing is adding in comments linking to pr's or stating that the patch can't be upstreamd which makes it easier for people maintaining the package in the future.

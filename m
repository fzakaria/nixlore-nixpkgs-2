From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.21.0+k3s1 -> 1.21.2+k3s1
Date: Tue, 13 Jul 2021 06:25:51 +0000
Message-ID: <130025.rc668462858@nixpkgs.nixlore.dev>
In-Reply-To: <130025.rc668063344@nixpkgs.nixlore.dev>
References: <130025@nixpkgs.nixlore.dev> <130025.rc668063344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130025#discussion_r668462858
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/patches/0002-Add-nixpkgs-patches.patch b/pkgs/applications/networking/cluster/k3s/patches/0002-Add-nixpkgs-patches.patch
> @@ -1,21 +1,19 @@
> [...]
> ----
> - scripts/build       | 20 ++++----------------
> - scripts/package-cli | 10 ++++++----
> - 2 files changed, 10 insertions(+), 20 deletions(-)
> -
> +-Subject: [PATCH 2/2] Add nixpkgs patches
> +-Original patch by: Euan Kemp <euank@euank.com>
> +-Adapted by: superherointj

I wouldn't worry much about the headers here; nixpkgs git history has the canonical authorship info, and it just happens that git format-patch with email headers is a convenient way to copy around and apply git commits.

What you've got looks good to me!

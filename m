From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.21.0+k3s1 -> 1.21.2+k3s1
Date: Mon, 12 Jul 2021 16:05:14 +0000
Message-ID: <130025.rc668063344@nixpkgs.nixlore.dev>
In-Reply-To: <130025.patch.5494ab9fde91@nixpkgs.nixlore.dev>
References: <130025@nixpkgs.nixlore.dev> <130025.patch.5494ab9fde91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130025#discussion_r668063344
X-GitHub-Login: mohe2015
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

Probably doesn't matter but I would keep the original attributes and just add a `Co-authored-by: superherointj`.

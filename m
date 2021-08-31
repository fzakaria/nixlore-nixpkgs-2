From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Tue, 31 Aug 2021 07:42:03 +0000
Message-ID: <127790.rc699067271@nixpkgs.nixlore.dev>
In-Reply-To: <127790.patch.29fdc0ce2d98@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev> <127790.patch.29fdc0ce2d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#discussion_r699067271
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
> @@ -72,8 +79,8 @@ pkgs <- as.data.table(available.packages(mirrorUrl, filters=c("R_version", "OS_t
>  pkgs <- pkgs[order(Package)]
> 
>  write(paste("updating", mirrorType, "packages"), stderr())
> -pkgs$sha256 <- parApply(cl, pkgs, 1, function(p) nixPrefetch(p[1], p[2]))

These changes are unrelated to the commit message. What issue/bug is being resolved here? Can be split into a separate commit addressing the bug.

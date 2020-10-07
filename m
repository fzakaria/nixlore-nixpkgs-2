From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Wed, 07 Oct 2020 23:21:50 +0000
Message-ID: <93883.c705243596@nixpkgs.nixlore.dev>
In-Reply-To: <93883@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#issuecomment-705243596
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bcdarwin Since the R packages in nixpkgs are updated so infrequently I am working on an overlay that uses the copies of the files from `r-modules`. I am going to apply the changes from this PR to my overlay because I have an immediate use case for them. I will also try to add our internal CRAN-like repository (we use Artifactory) and some way to install packages from multiple snapshots of MRAN (the new data.table doesn't build for some reason). Thanks!

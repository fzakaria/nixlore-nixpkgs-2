From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SPSDK fix and Pynitrokey 0.4.31 -> 0.4.34
Date: Wed, 29 Mar 2023 15:41:01 +0000
Message-ID: <221656.c1488864134@nixpkgs.nixlore.dev>
In-Reply-To: <221656@nixpkgs.nixlore.dev>
References: <221656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221656#issuecomment-1488864134
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message "python310Packages.spsdk: fix build by relaxing versions" could be misleading, because it not only affects python310Packages. Previous commits have used "python3Packages.spsdk" prefix (but also "python310Packages.spsdk" occurs at least once).

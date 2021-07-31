From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmp: fix cross compilation to windows
Date: Sat, 31 Jul 2021 11:46:16 +0000
Message-ID: <132188.c890336232@nixpkgs.nixlore.dev>
In-Reply-To: <132188@nixpkgs.nixlore.dev>
References: <132188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132188#issuecomment-890336232
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just ran into the same issue when trying to build pkgsCross.mingw32.hello on master. Same fix. Maybe this should go somewhere more general?

adding -lssp could probably go in pkgs/build-support/cc-wrapper/add-hardening.sh maybe?

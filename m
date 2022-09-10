From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpkgconf: 1.8.0 -> 1.9.2
Date: Sat, 10 Sep 2022 09:37:18 +0000
Message-ID: <185531.c1242683982@nixpkgs.nixlore.dev>
In-Reply-To: <185531@nixpkgs.nixlore.dev>
References: <185531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185531#issuecomment-1242683982
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the build of `build2`.  /cc the maintainers: @vale981, @r-burns
https://hydra.nixos.org/job/nixpkgs/trunk/build2.x86_64-linux

Also, I see no indication why this update was considered suitable for backporting to stable.  (significant change in version number, not marked with "security" or similar important bugfixes)

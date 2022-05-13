From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Fri, 13 May 2022 07:07:12 +0000
Message-ID: <147986.c1125725239@nixpkgs.nixlore.dev>
In-Reply-To: <147986@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#issuecomment-1125725239
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64 builds and runs fine.
aarch64-multiplatform fails. (Command used: ``nix-build . -A pkgsCross.aarch64-multiplatform.firefox``)
[log.txt](https://github.com/NixOS/nixpkgs/files/8684877/log.txt)

From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguardhome: add support for platforms other than x86_64-linux
Date: Sat, 18 Sep 2021 22:34:11 +0000
Message-ID: <124026.c922383191@nixpkgs.nixlore.dev>
In-Reply-To: <124026@nixpkgs.nixlore.dev>
References: <124026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124026#issuecomment-922383191
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eval check fails on aarch64-darwin
the solution is to add https://github.com/AdguardTeam/AdGuardHome/releases/download/v0.107.0-b.11/AdGuardHome_darwin_arm64.zip

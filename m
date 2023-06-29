From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] deepin: some trivial updates, upstream changes reviewed
Date: Thu, 29 Jun 2023 06:45:08 +0000
Message-ID: <240467.c1612509014@nixpkgs.nixlore.dev>
In-Reply-To: <240467@nixpkgs.nixlore.dev>
References: <240467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240467#issuecomment-1612509014
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks very much for your contribution

qt5integration and qt5platform-plugins are part of the dtk development suite， they should be upgraded together and try to keep the same version.


 I upgraded dtk to 5.6.12 on `dde-nixos flake`  https://github.com/linuxdeepin/dde-nixos/commit/4d32aaebabada661ae6385697dcd64fdfc23b2a6

At present, the DDE v23 version is basically available, but there are still some bugs, and a lot of unstable(git) version software is used. it has not been synchronized to nixpkgs for the time being

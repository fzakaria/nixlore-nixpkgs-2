From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.angr, python3Packages.keystone-engine: fix build for non-x86 linux
Date: Thu, 30 Dec 2021 06:02:51 +0000
Message-ID: <152634.c1002885435@nixpkgs.nixlore.dev>
In-Reply-To: <152634@nixpkgs.nixlore.dev>
References: <152634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152634#issuecomment-1002885435
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also this seems still broken on aarch64:

@ofborg build python38Packages.angrcli python39Packages.angrcli

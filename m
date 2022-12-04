From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: use emulator from the path that makes it find qemu
Date: Sun, 04 Dec 2022 17:42:11 +0000
Message-ID: <202088.c1336475819@nixpkgs.nixlore.dev>
In-Reply-To: <202088@nixpkgs.nixlore.dev>
References: <202088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202088#issuecomment-1336475819
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The emulator looks for qemu

qemu isn't mentioned in the expression anywhere so i assume its an impurity?
could either of the emulator/emulator be patched to directly use it

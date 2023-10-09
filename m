From: "0x416E64" <0x416E64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual studio code (vscode) only show a blank window after a recent update
Date: Mon, 09 Oct 2023 09:55:57 +0000
Message-ID: <259929.c1752701643@nixpkgs.nixlore.dev>
In-Reply-To: <259929@nixpkgs.nixlore.dev>
References: <259929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259929#issuecomment-1752701643
X-GitHub-Login: 0x416E64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happened to me to, with `code --verbose` was throwing shader compilation error, VS code started with `code  --disable-gpu-driver-bug-workarounds`, so it's somewhere with GPU drivers & electron.

Removing `~/.config/Code/GPUCache/` fixed the issue for me (and for now, supposedly the issue might return) even without the workaround electron flag.

Forum thread I found and referenced: https://bbs.archlinux.org/viewtopic.php?id=285507

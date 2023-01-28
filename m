From: "ValdikSS" <ValdikSS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eventual near-hangs with transparent hugepages
Date: Sat, 28 Jan 2023 14:10:05 +0000
Message-ID: <211548.c1407406963@nixpkgs.nixlore.dev>
In-Reply-To: <211548@nixpkgs.nixlore.dev>
References: <211548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211548#issuecomment-1407406963
X-GitHub-Login: ValdikSS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When it hangs, does reading `/proc/PID/cmdline` for qemu process also hangs? `ps aux` listing stops on qemu process and htop won't start for me.

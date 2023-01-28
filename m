From: "ValdikSS" <ValdikSS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eventual near-hangs with transparent hugepages
Date: Sat, 28 Jan 2023 14:20:46 +0000
Message-ID: <211548.c1407409144@nixpkgs.nixlore.dev>
In-Reply-To: <211548@nixpkgs.nixlore.dev>
References: <211548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211548#issuecomment-1407409144
X-GitHub-Login: ValdikSS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I attach strace to qemu process, it also hangs and seem to ignore the signals (`ctrl+c` does nothing).

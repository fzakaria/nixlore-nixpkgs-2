From: "ValdikSS" <ValdikSS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eventual near-hangs with transparent hugepages
Date: Sun, 22 Jan 2023 19:44:34 +0000
Message-ID: <211548.c1399587974@nixpkgs.nixlore.dev>
In-Reply-To: <211548@nixpkgs.nixlore.dev>
References: <211548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211548#issuecomment-1399587974
X-GitHub-Login: ValdikSS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a Nix user but I experience something similar. Did by a chance update to Kernel 6.1 enable MGLRU by default? `cat /sys/kernel/mm/lru_gen/enabled`

From: "ValdikSS" <ValdikSS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eventual near-hangs with transparent hugepages
Date: Sun, 29 Jan 2023 20:47:01 +0000
Message-ID: <211548.c1407765642@nixpkgs.nixlore.dev>
In-Reply-To: <211548@nixpkgs.nixlore.dev>
References: <211548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211548#issuecomment-1407765642
X-GitHub-Login: ValdikSS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yu Zhao, the developer of MGLRU, replied me privately:
>This is not a MGLRU bug -- it's likely caused by missing a recent fix for v6.1:
95e7a450b819 Revert "mm/compaction: fix set skip in fast_find_migrateblock"

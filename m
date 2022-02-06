From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Sun, 06 Feb 2022 17:13:03 +0000
Message-ID: <157497.c1030874516@nixpkgs.nixlore.dev>
In-Reply-To: <157497@nixpkgs.nixlore.dev>
References: <157497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157497#issuecomment-1030874516
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can test rebuild counts with the rebuild-amount.sh script

```
./maintainers/scripts/rebuild-amount.sh  HEAD^
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
   5291 x86_64-darwin
     33 x86_64-linux
```

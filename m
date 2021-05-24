From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.0.3 -> 21.1.1
Date: Mon, 24 May 2021 16:39:49 +0000
Message-ID: <119558.c847183001@nixpkgs.nixlore.dev>
In-Reply-To: <119558@nixpkgs.nixlore.dev>
References: <119558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119558#issuecomment-847183001
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat sounds good, that's also what I thought, thanks for the reply!

If I have time for it I'll try to investigate if we can avoid some of the rebuilds (AFAIK the build capacity on Darwin is more limited and it's also strange that there are more rebuilds on Darwin than on Linux - not sure if the Mesa dependencies are even needed on Darwin).
**Edit:** Accidentally rebased against `staging`, sorry about the incoming pings... :o
`@ofborg test sway`
Current rebuild numbers:
```console
$ ./maintainers/scripts/rebuild-amount.sh HEAD~
Estimating rebuild amount by counting changed Hydra jobs.
   1471 x86_64-darwin
    966 x86_64-linux
```

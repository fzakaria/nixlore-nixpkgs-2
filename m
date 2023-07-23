From: "ovlach" <ovlach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OrcaSlicer
Date: Sun, 23 Jul 2023 21:37:54 +0000
Message-ID: <239390.c1646965571@nixpkgs.nixlore.dev>
In-Reply-To: <239390@nixpkgs.nixlore.dev>
References: <239390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239390#issuecomment-1646965571
X-GitHub-Login: ovlach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see a segfault on my end:
> 
> ```
> [2023-07-23 17:16:28.702473] [0x00007fc981955c80] [trace]   Initializing StaticPrintConfigs
> add font of HarmonyOS_Sans_SC_Bold returns 1
> add font of HarmonyOS_Sans_SC_Regular returns 1
> zsh: segmentation fault (core dumped)  orca-slicer
> ```

Seems some problem with initialize configs. If i use old configs (from differently compiled version), works fine. If i delete configs, ends with segv.

Related to: https://github.com/prusa3d/PrusaSlicer/issues/9024

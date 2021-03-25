From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Thu, 25 Mar 2021 16:39:44 +0000
Message-ID: <116953.c807067310@nixpkgs.nixlore.dev>
In-Reply-To: <116953@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#issuecomment-807067310
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a more complex test, I also managed to get Friday Night Funkin' compiled & running with Haxe 4.2, though only v0.2.7.1. Building the current master with some required patches gets… *stuck?* Haxelib, Neko and its GCC subprocesses just keep eating away at the CPU without any new compiled results. I assume its a problem with one of the dependencies/FNF and not Haxe/Neko itself.

![grafik](https://user-images.githubusercontent.com/23431373/112506604-38a2d500-8d8e-11eb-87c6-af824a8241ec.png)

I'll still look forward to the 4.1 PR :slightly_smiling_face:

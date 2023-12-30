From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Sat, 30 Dec 2023 19:36:40 +0000
Message-ID: <179323.c1872590367@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1872590367
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TLATER thanks for your work in debugging this. I was recently setting up machines for young people to play Minecraft, and encountered the joys of the official launcher crashing.

> Is this sufficiently broken to mark it broken?

I'd say so. This has been ongoing for ~18 months, give or take (_in addition to_ however long it was occurring prior to this issue being opened). It was a fairly frustrating experience, and I found this issue only after I had decided to use `prismlauncher`. I'm happy enough with the decision, but it still seems like we need to either figure out how to fix this, or remove the `minecraft-launcher` package.

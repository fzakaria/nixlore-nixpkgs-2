From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Fri, 13 May 2022 12:54:55 +0000
Message-ID: <172820.c1126026308@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1126026308
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I guess, but they're actually patching the upstream script to compress during installation, which we might also be able to do? Though it doesn't seem like it's less work...
> 
> It should be the same amount of work, but it would avoid an intermediate uncompressed output.

The thing is, we'd still need to have an uncompressed output for older kernels, so that's not really helpful. Arch just doesn't ship kernels that old.

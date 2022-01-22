From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: fix library patching and use proot to enable cnsetuputil2
Date: Sat, 22 Jan 2022 01:32:49 +0000
Message-ID: <156090.c1019007694@nixpkgs.nixlore.dev>
In-Reply-To: <156090@nixpkgs.nixlore.dev>
References: <156090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156090#issuecomment-1019007694
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kazcw I don't know if you still have a canon printer, or if you've just decided to use your fork permanently, but this is an update that should do similar things without requiring a custom strace wrapper, it just uses proot instead

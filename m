From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: fix library patching and use proot to enable cnsetuputil2
Date: Sat, 22 Jan 2022 01:14:31 +0000
Message-ID: <156090.c1019002944@nixpkgs.nixlore.dev>
In-Reply-To: <156090@nixpkgs.nixlore.dev>
References: <156090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156090#issuecomment-1019002944
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, an alternative to proot is libredirect: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/libredirect/default.nix Although, I don't know it would better in this case or not.

Since libredirect uses LD_PRELOAD, I don't believe it's able to handle redirection for data files like is necessary in this case.

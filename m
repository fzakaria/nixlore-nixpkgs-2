From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ocenaudio fails due to bad hash
Date: Sat, 04 Dec 2021 15:07:09 +0000
Message-ID: <147676.c986042251@nixpkgs.nixlore.dev>
In-Reply-To: <147676@nixpkgs.nixlore.dev>
References: <147676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147676#issuecomment-986042251
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like aur has the same problem 
https://aur.archlinux.org/packages/ocenaudio-bin/
> The checksum is correct, but the version is not. And since ocenaudio download is not versioned (that's an upstream problem), the checksum from 2.9.4 does not match the new version 2.9.5.

this should be reported upstream.

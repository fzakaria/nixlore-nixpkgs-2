From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Fri, 03 Dec 2021 08:55:49 +0000
Message-ID: <148197.c985328883@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-985328883
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It strikes me this could be an ideal multi-output package, [...]

Fixed-output and multi-output derivations can't be mixed.  At least as of nix a few years ago.  FOD really decreases the impact of the size here.  Still, I can imagine multiple FODs sharing the same `src`.

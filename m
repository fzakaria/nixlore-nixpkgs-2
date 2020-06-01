From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: fix broken patch hash
Date: Mon, 01 Jun 2020 21:39:30 +0000
Message-ID: <89326.c637126430@nixpkgs.nixlore.dev>
In-Reply-To: <89326@nixpkgs.nixlore.dev>
References: <89326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89326#issuecomment-637126430
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last time I got pissed by such a breakage and didn't want to cause a rebuild nor increase nixpkgs repo size, I created a [bit-perfect mirror](https://github.com/vcunat/patch-mirror) for that patch.  I could add this one as well (`nix build -f . libssh2.patches` got it for me), but I wasn't being completely rational at that moment and I'm not yet perfectly sure if the approach is a good one.

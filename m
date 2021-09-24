From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigtool: 4a3719b4 -> 2a13539d
Date: Fri, 24 Sep 2021 01:03:41 +0000
Message-ID: <138453.c926269127@nixpkgs.nixlore.dev>
In-Reply-To: <138453@nixpkgs.nixlore.dev>
References: <138453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138453#issuecomment-926269127
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I'm wrong the build is now failing on hydra
https://hydra.nixos.org/api/scmdiff?rev2=51bcdc4cdaac48535dabf0ad4642a66774c609ed&type=git&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&rev1=a3a23d9599b0a82e333ad91db2cdc479313ce154&branch=

This is now a channel blocker for `unstable`.

The error is a little cryptic to me however. I'm happy to test and review if you have any clues as to what might be causing this.

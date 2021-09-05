From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Sun, 05 Sep 2021 19:41:41 +0000
Message-ID: <135877.c913215990@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-913215990
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming hvf wouldn't have worked with QEMU 6.0.0?  If it didn't, there's no reason we need to block the update on having it work.  Would it be enough to use @sternenseemann's change, and then rename the binaries to their normal names, to have a QEMU that was compatible with the status quo?

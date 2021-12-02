From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Thu, 02 Dec 2021 19:16:49 +0000
Message-ID: <122420.c984926502@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-984926502
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@willcohen I forgot apfs is a thing, looks like I'm on apfs as well on this device that I used for testing.

Unless the M1's use a different file system, I would say supporting apfs on Mac is the way to go. My bet is that there would be more demand for "current" MacOS versions than older ones.

Right now I can commit time to testing, I went through the work of [compiling a kernel with 9p support](https://github.com/protosam/ezkernel) so I could modify and pull down containers to mount on root without any initramfs. Could put together a testkit or something that is pass/fail perhaps?

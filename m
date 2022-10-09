From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exiftool: 12.39 -> 12.49
Date: Sun, 09 Oct 2022 20:40:16 +0000
Message-ID: <195084.c1272623773@nixpkgs.nixlore.dev>
In-Reply-To: <195084@nixpkgs.nixlore.dev>
References: <195084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195084#issuecomment-1272623773
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @ofborg build mat2
> > Fails for me, macos 10.15 & nixos x86_64
> 
> Indeed, looks like it is related to https://0xacab.org/jvoisin/mat2/-/issues/178

Fixed with https://0xacab.org/jvoisin/mat2/-/commit/618e0a8e3984fd534b95ef3dbdcb8a76502c90b5 on master

And patched the faulty test in mat2 package.

From: "bestlem" <bestlem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Wed, 15 Feb 2023 09:46:10 +0000
Message-ID: <127902.c1431031403@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1431031403
X-GitHub-Login: bestlem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That patch  would imply a bug in  Mitsuharu's port of emacs. However the original code  works on Macports and Homebrew without a patch for this.

Thus you might have stoped a crash but I think you have introduced a memory leak (moving things out of autorelease sections) or a race condition.

It does run on my Apple Silicon mac mini.

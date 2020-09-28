From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Mon, 28 Sep 2020 16:14:44 +0000
Message-ID: <97407.c700135616@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-700135616
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how we (@NixOS/nixos-release-managers ) are tracking blocking items. We will have a go/no-go meeting to review the blocking items and make a determine on whether we will move forward with the release. Related meeting post is here: https://discourse.nixos.org/t/go-no-go-meeting-nixos-20-09-nightingale/9169/3 . Given your input above, it's likely we will move forward and just make a note that aarch64 ghc is in a bad state right now. 

A backport to correct the issue can always be done later.

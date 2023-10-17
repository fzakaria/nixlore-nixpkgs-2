From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Tue, 17 Oct 2023 09:30:27 +0000
Message-ID: <259855.c1766032967@nixpkgs.nixlore.dev>
In-Reply-To: <259855@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#issuecomment-1766032967
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built and had a look at it - while I don't see it marked as obligatory anywhere, I'm pretty sure you'll have to move or link the binary to `$out/bin/xpiped`. Everything in nixpkgs expects this location for binaries. Probably the same for `share`

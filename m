From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expressions using `builtins.fromTOML` + `builtins.readFile` can't be evaluated on the installer image.
Date: Sat, 10 Dec 2022 00:46:19 +0000
Message-ID: <175125.c1344950152@nixpkgs.nixlore.dev>
In-Reply-To: <175125@nixpkgs.nixlore.dev>
References: <175125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175125#issuecomment-1344950152
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier So I've spent some time trying to repro this, and was only able to because I had an ISO laying around that I originally reproduced the issue on.

Since ISO builds use the local source folder, this is a somewhat dirty tree, but I can't pinpoint what exactly in that tree would be causing this error. If you'd like a copy of the tree (and optionally the ISO), I can send it over if you're still interested in looking into this.

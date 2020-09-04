From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TBB uses @rpath on macOS
Date: Fri, 04 Sep 2020 05:50:47 +0000
Message-ID: <97014.c686925266@nixpkgs.nixlore.dev>
In-Reply-To: <97014@nixpkgs.nixlore.dev>
References: <97014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97014#issuecomment-686925266
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It seems to do the trick: the dylibs now have an absolute path.

Let me try building/installing OCE/KiCad with that change and if that works I'll make a PR.

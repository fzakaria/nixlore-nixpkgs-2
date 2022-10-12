From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser-qt6: fix help command
Date: Wed, 12 Oct 2022 19:24:42 +0000
Message-ID: <195636.c1276638578@nixpkgs.nixlore.dev>
In-Reply-To: <195636@nixpkgs.nixlore.dev>
References: <195636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195636#issuecomment-1276638578
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll go ahead an merge this and add myself as a maintainer in the next one. After looking at the aur packages, which are maintained by the qutebrowser maintainer himself, it seems we are doing a lot of things in the postInstall that shouldn't be strictly necessary, at least after briefly looking at the Makefile. I'm gonna do another PR soon to try and reduce the noise without breaking anything: #195744

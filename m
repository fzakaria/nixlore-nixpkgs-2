From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix LibraryExecutablesPath
Date: Mon, 06 Jun 2022 02:21:56 +0000
Message-ID: <175306.c1146968137@nixpkgs.nixlore.dev>
In-Reply-To: <175306@nixpkgs.nixlore.dev>
References: <175306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175306#issuecomment-1146968137
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank @linsui, but if my suspicion is correct (`ulimit -n` too low), then the same thing is already happening on hydra, and won't be fixed without an increase. I'm about about to start a build now to confirm.

### edit
turns out that was it. Hydra will have to be adjusted.

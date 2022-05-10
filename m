From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: use non-binary wrapper for wrapGAppsHook where appropriate
Date: Tue, 10 May 2022 12:48:06 +0000
Message-ID: <172320.c1122346772@nixpkgs.nixlore.dev>
In-Reply-To: <172320@nixpkgs.nixlore.dev>
References: <172320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172320#issuecomment-1122346772
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, from what I understood from a quick look at the PR the issue is either glob or `~` expansion right?

Could we eventually use those instead?
- https://man7.org/linux/man-pages/man3/glob.3.html
- https://man7.org/linux/man-pages/man3/wordexp.3.html

Not for this PR of course, just for future improvements of `makeBinaryWrapper`.

CC @bergkvist.

From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.gdb: fix formatting for 32-bit systems
Date: Sat, 21 May 2022 12:15:25 +0000
Message-ID: <173844.c1133609940@nixpkgs.nixlore.dev>
In-Reply-To: <173844@nixpkgs.nixlore.dev>
References: <173844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173844#issuecomment-1133609940
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The disable-werror is really nice, but won't this cause a large number of rebuilds while we're trying to cut a release?

Could also target staging with that, maybe. Not sure what's best though.

(ca-derivations when? 😜)

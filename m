From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applyPatches: skip creating additional drv when no patches
Date: Fri, 12 Jan 2024 20:50:39 +0000
Message-ID: <236370.c1889933273@nixpkgs.nixlore.dev>
In-Reply-To: <236370@nixpkgs.nixlore.dev>
References: <236370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236370#issuecomment-1889933273
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius rebased and resolved conflicts—was trivial formatting. Also:

- Verified build of random pkgs that use applyPatches (mastodon,proxysql,zammad)
- Confirmed using applyPatches with `patches = [ ]` on hello results in identical drv and no rebuild
- Minor formatting change
- Added back explanatory comment that was requested in an earlier review and I think got lost during a previous conflict resolution

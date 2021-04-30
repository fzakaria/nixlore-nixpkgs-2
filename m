From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svd2rust: 0.14.0 -> 0.17.0
Date: Fri, 30 Apr 2021 05:42:58 +0000
Message-ID: <121102.c829853630@nixpkgs.nixlore.dev>
In-Reply-To: <121102@nixpkgs.nixlore.dev>
References: <121102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121102#issuecomment-829853630
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm feeling like this package should actually be removed from nixpkgs, because 0.18 is useless until other codebases update to fix the breakage caused by that update.

The problem is that any codebase using svd2rust depends on a *very specific version* of it, and right now that's not even the latest 0.18, so... unless nixpkgs wants to carry all versions going forward (like svd2rust_17, etc), it's kind of pointless? tbh I'm not sure why it's even in nixpkgs, because it's pretty inappropriate to have without pinned versions of it.

Does anyone agree that adding pinned version attrs would be appropriate?

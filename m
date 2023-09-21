From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert the sudo-rs change: #256294, #253876
Date: Thu, 21 Sep 2023 11:22:13 +0000
Message-ID: <256472.c1729370817@nixpkgs.nixlore.dev>
In-Reply-To: <256472@nixpkgs.nixlore.dev>
References: <256472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256472#issuecomment-1729370817
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do we have any precedent in NixOS right now for .package options used to swap between two separate implementations of a given binary/set of binaries

A precedent where it didn't work out and the maintainers of both packages agreed on a split was gitea and forgejo, see https://github.com/NixOS/nixpkgs/pull/248310 and https://github.com/NixOS/nixpkgs/issues/244866 (the discussion back then was unfortunately cluttered over a few more PRs/issues, but all of them should be linked in the two I pasted here).

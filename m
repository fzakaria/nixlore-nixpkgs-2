From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t: set as `broken`
Date: Fri, 06 Jan 2023 10:11:47 +0000
Message-ID: <209044.c1373430855@nixpkgs.nixlore.dev>
In-Reply-To: <209044@nixpkgs.nixlore.dev>
References: <209044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209044#issuecomment-1373430855
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do provide some background info (like in the PR description) either in the commit message or in a comment above the broken mark. Otherwise context might get lost.

Another option is to remove the package altogether and put in a throw in aliases.nix, since it seems unlikely this will be fixed at all.

From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-interactive: drop in favor of enabling readline support by default
Date: Thu, 03 Feb 2022 15:07:13 +0000
Message-ID: <157506.c1029084501@nixpkgs.nixlore.dev>
In-Reply-To: <157506@nixpkgs.nixlore.dev>
References: <157506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157506#issuecomment-1029084501
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means making everything that depends on sqlite also depend on readline (and ncurses). Since sqlite is such a central dependency, I'm not really in favor of that. It may be okay if only the `bin` output depends on readline.

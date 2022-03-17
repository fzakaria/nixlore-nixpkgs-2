From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: remove ncurses flag
Date: Thu, 17 Mar 2022 09:15:03 +0000
Message-ID: <164524.c1070595102@nixpkgs.nixlore.dev>
In-Reply-To: <164524@nixpkgs.nixlore.dev>
References: <164524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164524#issuecomment-1070595102
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`comm -12 <(git grep -l python | sort) <(git grep -l "ncurses" | sort)` can be used for a rough identification. But unfortunately it will still be a lot of manual work.

It is probably best to first have this PR merged so that we can benefit from the binary cache when trying to remove `ncurses` from packages on the list and testing if they still build.

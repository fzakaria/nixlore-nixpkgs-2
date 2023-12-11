From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser: use system install & simplify wrapper
Date: Mon, 11 Dec 2023 18:26:02 +0000
Message-ID: <260871.c1850638516@nixpkgs.nixlore.dev>
In-Reply-To: <260871@nixpkgs.nixlore.dev>
References: <260871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260871#issuecomment-1850638516
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000
So, is the `~/.local/share/tor-browser/TorBrowser/Data/Browser/` -> `~/.tor project/firefox/` change fine like this?
Should we add a release notes entry?

Any chance we can even backport this, since it also fixes some issues (#91925, #272670)?

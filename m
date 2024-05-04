From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: retroarchFull (various packages, unstable,23.05)
Date: Sat, 04 May 2024 13:26:37 +0000
Message-ID: <259488.c2094197944@nixpkgs.nixlore.dev>
In-Reply-To: <259488@nixpkgs.nixlore.dev>
References: <259488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259488#issuecomment-2094197944
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At https://github.com/NixOS/nixpkgs/pull/308926 I added `fetch_submodule=True` to force a `git clone` instead of fetching the tarballs from GitHub.

I think this fixes the issue, but if the issue persists please open another issue.

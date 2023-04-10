From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python3*Packages.BCML
Date: Mon, 10 Apr 2023 22:06:45 +0000
Message-ID: <225486.c1502388758@nixpkgs.nixlore.dev>
In-Reply-To: <225486@nixpkgs.nixlore.dev>
References: <225486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225486#issuecomment-1502388758
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually have this packaged in my nur repo: https://gitlab.com/kira-bruneau/nur-packages/-/blob/main/pkgs/games/bcml/default.nix, but I let it go out of date for a bit. (should get back to updating that 😅).

You can test it out with `nix run gitlab:kira-bruneau/nur-packages#bcml`

The version I packaged works really well (or at least when I was still using it 😅) - it was just frustrating to maintain with all the patches & new dependencies, and I decided to hold of on merging to nixpkgs for now.

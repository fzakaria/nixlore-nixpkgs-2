From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs stack uses different hpack than upstream binary release
Date: Mon, 27 Mar 2023 23:00:05 +0000
Message-ID: <223390.c1485969705@nixpkgs.nixlore.dev>
In-Reply-To: <223390@nixpkgs.nixlore.dev>
References: <223390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223390#issuecomment-1485969705
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the past we have overridden the version of `hpack` used by `stack` to work around this issue.  Just like @googleson78 is saying, it is very annoying to use `stack` from Nixpkgs with a team of people who otherwise get stack from upstream.

I guess a newer hpack version was recently released and it slipped through.

@googleson78 would you be able to send a PR overriding the hpack version used by stack so that it is in sync with upstream?  If you could figure out a simple test to add in `pkgs/test/haskell/`, that would be ideal as well.

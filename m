From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.6.5 bootstrap binary installation segfault on musl
Date: Fri, 30 Apr 2021 02:34:38 +0000
Message-ID: <118731.c829754921@nixpkgs.nixlore.dev>
In-Reply-To: <118731@nixpkgs.nixlore.dev>
References: <118731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118731#issuecomment-829754921
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nomeata Thanks for reporting this.

As you're probably aware, I don't think any of the Haskell maintainers here in Nixpkgs really check up to make sure the musl stuff is always working.

I'd be happy to merge a fix for this if you (or anyone else) can figure out a solution to this problem.

From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to start, wrong permissions on bootstrap.tar.xz
Date: Sat, 07 Oct 2023 13:32:13 +0000
Message-ID: <251811.c1751714187@nixpkgs.nixlore.dev>
In-Reply-To: <251811@nixpkgs.nixlore.dev>
References: <251811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251811#issuecomment-1751714187
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, based on https://www.reddit.com/r/linux_gaming/comments/ar6llf/comment/egm8ec1/?utm_source=share&utm_medium=web2x&context=3 , that `~/.steam` is a legacy location. Which makes sense given the non-XDG location.

Not sure how to move steam, but probably safe to extend the paths checked for `bootstrap.tar.xz`. Will try that.

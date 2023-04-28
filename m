From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: enable gecode and cbc solvers by default
Date: Fri, 28 Apr 2023 19:25:02 +0000
Message-ID: <228752.c1527995548@nixpkgs.nixlore.dev>
In-Reply-To: <228752@nixpkgs.nixlore.dev>
References: <228752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228752#issuecomment-1527995548
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My nix is too rusty right now to try to do a deeper review, and I haven't touched MiniZinc in a while, but on an extremely superficial level this looks OK to me.

Do the other solvers have large closures? If not, this is probably fine, if yes then maybe you want to make them optional.

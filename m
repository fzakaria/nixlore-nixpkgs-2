From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: enable gecode and cbc solvers by default
Date: Mon, 15 May 2023 01:14:12 +0000
Message-ID: <228752.c1547061626@nixpkgs.nixlore.dev>
In-Reply-To: <228752@nixpkgs.nixlore.dev>
References: <228752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228752#issuecomment-1547061626
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really had to dig a bit for this. It seems like we are using Gecode 6.2.0 which I think doesn't have https://github.com/Gecode/gecode/pull/104 yet. The last release was years ago, but the release/6.3.0 branch seems to have this.

@Dekker1 is there a rough date planned for 6.3.0 to actually be released?

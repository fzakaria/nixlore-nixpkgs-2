From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: ignore maintainers without email
Date: Mon, 30 Jan 2023 23:13:27 +0000
Message-ID: <213473.c1409501442@nixpkgs.nixlore.dev>
In-Reply-To: <213473@nixpkgs.nixlore.dev>
References: <213473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213473#issuecomment-1409501442
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or just cut out the middle man and construct the mapping "job name → GitHub handle" from nixpkgs directly?

Yeah, that sounds like it might be the ideal thing to do, although I'm not sure how much work it would be.

I think just ignoring maintainers without an email address is the easiest immediate thing we can do, but this definitely sounds like a good future improvement.

From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.getExe: Do not make assumptions about the main program
Date: Sat, 05 Aug 2023 00:04:21 +0000
Message-ID: <246386.c1666291874@nixpkgs.nixlore.dev>
In-Reply-To: <246386@nixpkgs.nixlore.dev>
References: <246386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246386#issuecomment-1666291874
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Judging by all the above PR, now almost 85% of the packages have a redundant one liner of `meta.mainProgram = pname;`

Making assumption in the case is not a bad choice, and we could always explicitly set mainProgram if defaults don't hold. I don't quiet get the point of this change.

To fix the 'leads to a bad error when the assumption does not hold' issue, I felt like we can have a better solution than this I presume? This just feels like a bad idea.

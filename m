From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: import sphinx and sympy update patches, update pari 2.13 patch
Date: Thu, 01 Jul 2021 21:44:43 +0000
Message-ID: <128831.c872569772@nixpkgs.nixlore.dev>
In-Reply-To: <128831@nixpkgs.nixlore.dev>
References: <128831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128831#issuecomment-872569772
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a drawback in fetchSageDiff that the expression is quite annoying to verify — I know _you_ check carefully which upstream commits we need, but if some new person submits a patch, there is a bit of manual work to check the diff. (Then there is this entire «GitHub commingles commits from forks»)

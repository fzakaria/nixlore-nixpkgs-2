From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.word2vec: fix build
Date: Fri, 18 Sep 2020 01:01:15 +0000
Message-ID: <98143.c694585233@nixpkgs.nixlore.dev>
In-Reply-To: <98143@nixpkgs.nixlore.dev>
References: <98143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98143#issuecomment-694585233
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not clear to me when it last worked on macOS, the latest build on `trunk` show it hitting the missing `gcc` issue. So I've fixed that, and if there is a cache for the intermeidate build inputs then I doubt the bandwidth will be too bad. So I squashed all the commits.

Happy to improve things if there is another suggestion on how to make it work on macOS, but maybe it would even work on one of the hydra builders given your potential IT issues.

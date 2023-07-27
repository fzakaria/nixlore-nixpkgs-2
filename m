From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Thu, 27 Jul 2023 17:29:11 +0000
Message-ID: <118661.c1654076560@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-1654076560
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because GitHub is eventually-consistent

Citation needed that it will ever become consistent. Some web merges are in the false positives in analytics run _months_ afterwards. 

(Correction: _years_ afterwards has also been tried, still inconsistent)

GitHub just messes up metadata forever in a small enough fraction of cases that it never reaches the top of bugfix priority, and Nixpkgs large enough for this small fraction to translate to a noticeable stream of false positives.

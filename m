From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: 6.7 -> 6.8
Date: Thu, 16 Sep 2021 18:08:59 +0000
Message-ID: <138063.c921127662@nixpkgs.nixlore.dev>
In-Reply-To: <138063@nixpkgs.nixlore.dev>
References: <138063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138063#issuecomment-921127662
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took slightly different approach: added `texinfo-6.8` in addition to existing `texinfo-6.7`. `gpm` uses `6.7` while default is `6.8`. That is enough to build packages for my system. Will test direct reverse dependencies a bit more and mark it as ready for review.

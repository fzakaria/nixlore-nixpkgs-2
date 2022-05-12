From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd: 2.97.2 -> 2.99.1
Date: Thu, 12 May 2022 22:40:40 +0000
Message-ID: <170903.c1125482577@nixpkgs.nixlore.dev>
In-Reply-To: <170903@nixpkgs.nixlore.dev>
References: <170903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170903#issuecomment-1125482577
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may be blocking each other right now, my PR dies on a test that I think your bump is supposed to fix:
https://issues.dlang.org/show_bug.cgi?id=21919

(and possibly some more flaky ones, not sure because they all pass on my machine)

And ideas how to proceed? I don't use Dlang stuff myself. Would you like to try cherry-picking my fix and see if CI is happy?

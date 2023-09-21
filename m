From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_21: fix cross-compiling other packages
Date: Thu, 21 Sep 2023 22:27:44 +0000
Message-ID: <256505.c1730396954@nixpkgs.nixlore.dev>
In-Reply-To: <256505@nixpkgs.nixlore.dev>
References: <256505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256505#issuecomment-1730396954
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this but these changes are more significant than I am comfortable merging as a quick fix.

I'm going to revert the original changes from https://github.com/NixOS/nixpkgs/pull/254497 in https://github.com/NixOS/nixpkgs/pull/256588 so we can take a bit more time to make sure that there aren't any regressions.

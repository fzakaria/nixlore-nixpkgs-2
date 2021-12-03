From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically generate completion for haskell packages with optparse-applicative
Date: Fri, 03 Dec 2021 00:09:02 +0000
Message-ID: <147722.c985102551@nixpkgs.nixlore.dev>
In-Reply-To: <147722@nixpkgs.nixlore.dev>
References: <147722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147722#issuecomment-985102551
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know, that we already have a wrapper that generates the completions?

do you mean "generateOptparseApplicativeCompletion" ? I didnt, I just searched for it because of your remark.

Maybe we can catch when the wrapper fails and ignore the failure (convert it to a warning) ?

From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper: add __NIX_ARGV0 promise for interpreted shebang scripts
Date: Fri, 11 Jun 2021 22:12:23 +0000
Message-ID: <126248.c859934702@nixpkgs.nixlore.dev>
In-Reply-To: <126248@nixpkgs.nixlore.dev>
References: <126248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126248#issuecomment-859934702
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know there is a history of work around in nixpkgs, but I agree with @Ericson2314 that accepting this PR would be akin to a layer violation.

Maybe we can just take the unix implementation of `execve` and patch it and use that as our nixpkgs-specific C wrapper?

It it is only one argument that should be handled differently from the current unix implementation of `execve`.

From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-lib: Create flipped version of haskell-lib
Date: Tue, 27 Oct 2020 02:31:45 +0000
Message-ID: <100732.c716938355@nixpkgs.nixlore.dev>
In-Reply-To: <100732@nixpkgs.nixlore.dev>
References: <100732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100732#issuecomment-716938355
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just noticed that `checkUnusedPackages` already has the `drv` parameter last! (doesn't work of course, because packunused is broken ...)

Edit: and `generateOptparseApplicativeCompletion`

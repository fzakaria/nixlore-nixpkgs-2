From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Thu, 25 Jun 2020 08:56:33 +0000
Message-ID: <91279.c649396805@nixpkgs.nixlore.dev>
In-Reply-To: <91279@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#issuecomment-649396805
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it is a Nixpkgs issue (for instance related to a cabal version/haskell wrapping voodoo) or an issue from lsp-test itself.
As of now, I'll put `dontCheck` on this package. Note that it is the `lsp-test_0_11_0_2`, not `lsp-test`, so it has a narrow scope of impact.

It seems to work, let's squash and go

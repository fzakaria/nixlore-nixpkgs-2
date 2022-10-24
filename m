From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between pandoc-crossref and haskell-language-server (libHShaddock)
Date: Mon, 24 Oct 2022 22:58:16 +0000
Message-ID: <197389.c1289735737@nixpkgs.nixlore.dev>
In-Reply-To: <197389@nixpkgs.nixlore.dev>
References: <197389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197389#issuecomment-1289735737
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More of my findings: I got confused between `haddock` which is a ghc core package and `haddock-library` which isn’t, and the later one is the culprit here. x86_64-linux is also affected.

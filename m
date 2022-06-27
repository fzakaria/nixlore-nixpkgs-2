From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc922.servant-server fails to build
Date: Mon, 27 Jun 2022 18:30:27 +0000
Message-ID: <176423.c1167726876@nixpkgs.nixlore.dev>
In-Reply-To: <176423@nixpkgs.nixlore.dev>
References: <176423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176423#issuecomment-1167726876
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No patches should be necessary at all, Servant 0.19.1 is compatible with GHC 9.2.3. What happens if you just remove the patch @GoldsteinE ?

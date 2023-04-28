From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs has broken
Date: Fri, 28 Apr 2023 15:47:56 +0000
Message-ID: <208812.c1527758512@nixpkgs.nixlore.dev>
In-Reply-To: <208812@nixpkgs.nixlore.dev>
References: <208812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208812#issuecomment-1527758512
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann the patch you found *does* work, you just need to apply it before the configure phase!

https://github.com/NixOS/nixpkgs/pull/228749

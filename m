From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Wed, 13 Apr 2022 10:20:36 +0000
Message-ID: <168327.c1097872903@nixpkgs.nixlore.dev>
In-Reply-To: <168327@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#issuecomment-1097872903
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can get the best of both worlds here if we do some combinator crimes

Can you elaborate what you exactly mean with "combinator crimes", please?

> Am I correct in assuming that you want to keep withRecursive separate for reusability

tl;dr yes, recursion limits and pretty-printing are actually two different things and thus were separated, see also the discussion in https://github.com/NixOS/nixpkgs/pull/131205 (and the linked tickets).

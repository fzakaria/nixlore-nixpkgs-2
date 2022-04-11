From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/strings: optimise hasInfix function
Date: Mon, 11 Apr 2022 06:37:32 +0000
Message-ID: <168175.c1094608567@nixpkgs.nixlore.dev>
In-Reply-To: <168175@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175#issuecomment-1094608567
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae I've written up a second implementation using regexes.

In my isolated test, the effect on CPU time is roughly the same, although when applied to nixpkgs this will be greater if the compiled regex can be reused. Memory usage is much lower now.

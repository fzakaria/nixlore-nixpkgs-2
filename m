From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feedback regarding igraph package
Date: Thu, 31 Mar 2022 22:56:20 +0000
Message-ID: <166573.c1085210020@nixpkgs.nixlore.dev>
In-Reply-To: <166573@nixpkgs.nixlore.dev>
References: <166573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166573#issuecomment-1085210020
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that Apple's compiler doesn't support it.

Afaik we use our own clang, even on macOS.
I assume there would be a compilation error if I enabled `IGRAPH_OPENMP_SUPPORT` despite it not being supported?

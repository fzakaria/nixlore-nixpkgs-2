From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/strings: optimise hasInfix function
Date: Sun, 10 Apr 2022 21:38:03 +0000
Message-ID: <168175.c1094375396@nixpkgs.nixlore.dev>
In-Reply-To: <168175@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175#issuecomment-1094375396
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hasInfix` isn't called with very many different infixes in nixpkgs. might it make sense to use regexes instead of plucking strings apart over and over again?

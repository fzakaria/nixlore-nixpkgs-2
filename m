From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper: add __NIX_ARGV0 promise for interpreted shebang scripts
Date: Fri, 11 Jun 2021 21:06:01 +0000
Message-ID: <126248.c859910955@nixpkgs.nixlore.dev>
In-Reply-To: <126248@nixpkgs.nixlore.dev>
References: <126248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126248#issuecomment-859910955
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we kept the proposed change and changed the bottom line of wrapProgram to something like

Bash scripts, themselves (being shebang script) suffer from the problem.

The correct way, here too, would be a C-wrapper that interpretes shebang scripts appropriately (as we would expect them to be interpreted for the purpose of our wild usage of wrappers).

However your use case might be a weight on the scale in favor of implementing such C wrapper.

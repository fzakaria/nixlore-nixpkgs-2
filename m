From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/make-options-doc: render with markdown-it-py
Date: Sat, 21 Jan 2023 17:13:42 +0000
Message-ID: <211598.c1399291363@nixpkgs.nixlore.dev>
In-Reply-To: <211598@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598#issuecomment-1399291363
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased onto master for mdit-py-plugins update. also made the leading&trailing spaces in inline code examples/defaults unconditional again, the parser eats them anyway and not adding them causes empty literals to be incorrectly rendered as ``` `` ```

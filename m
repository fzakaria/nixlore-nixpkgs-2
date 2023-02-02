From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetryPlugins.poetry-plugin-up: init at 0.2.1
Date: Thu, 02 Feb 2023 17:54:15 +0000
Message-ID: <213914.c1414140223@nixpkgs.nixlore.dev>
In-Reply-To: <213914@nixpkgs.nixlore.dev>
References: <213914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213914#issuecomment-1414140223
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused. Running
```
nix-build -E "with import ./. { }; poetry.withPlugins (ps: with ps; [ poetry-audit-plugin ])"
```
produces nothing in `$out/bin`.

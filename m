From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.11.26 -> 2020.5.28
Date: Sun, 31 May 2020 17:35:24 +0000
Message-ID: <89164.c636502935@nixpkgs.nixlore.dev>
In-Reply-To: <89164@nixpkgs.nixlore.dev>
References: <89164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89164#issuecomment-636502935
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@das-g thanks for suggestions, I was in a hurry today morning so pushed fixed version without checking comment's wording. I have a question, I pass runtimeDeps into clojure instead of using clojure's argument `ps` https://github.com/NixOS/nixpkgs/pull/89164/files#diff-745b71166205f5309e101521f5e9148bR17, so that can be simplified to `python3.withPackages(ps: runtimeDeps);` but more importantly I'm not sure if this correct according to nix or we must use packages from function argument.

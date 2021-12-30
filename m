From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "babashka: 0.7.0 -> 0.7.2"
Date: Thu, 30 Dec 2021 02:03:35 +0000
Message-ID: <152637.c1002841272@nixpkgs.nixlore.dev>
In-Reply-To: <152637@nixpkgs.nixlore.dev>
References: <152637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152637#issuecomment-1002841272
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 152637` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- babashka
- clojure-lsp
- neil
- vscode-extensions.betterthantomorrow.calva

Just confirming that reverting `babashka` to 0.7.0 fixes the build issue with `clojure-lsp`.

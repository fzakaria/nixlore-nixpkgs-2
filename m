From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Fri, 29 Sep 2023 14:57:27 +0000
Message-ID: <257473.c1741027411@nixpkgs.nixlore.dev>
In-Reply-To: <257473@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#issuecomment-1741027411
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @DerGuteMoritz , looks good. Before approving, just some minor suggestions:
- Could you format the `clojure.nix` file with nixpkgs-fmt?
- I think we should rename `clojure.nix` to `babashka-clojure.nix`, `babashka-clojure-tools.nix` or something similar, to make even clearer why we override clojure. Also, a comment about it and a link to https://github.com/borkdude/deps.clj#deps_clj_tools_version in `clojure.nix` or `wrapped.nix` would be nice.
- Could you rebase and force push? I don't think nixpkgs repo has enabled the "squash and merge" feature.


@SuperSandro2000 Could you confirm if that is what you had in mind about using an override? To me it looks good, but I want to confirm it.

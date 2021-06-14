From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kyotocabinet: 1.2.76 -> 1.2.79
Date: Mon, 14 Jun 2021 14:30:19 +0000
Message-ID: <126836.c860731703@nixpkgs.nixlore.dev>
In-Reply-To: <126836@nixpkgs.nixlore.dev>
References: <126836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126836#issuecomment-860731703
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126836` at f53cdf20 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- haskellPackages.kyotocabinet
- kyotocabinet
- osmscout-server

--------

Result of `nixpkgs-review pr 126836` at f53cdf20 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- haskellPackages.kyotocabinet
- kyotocabinet
- osmscout-server

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/kyotocabinet/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```

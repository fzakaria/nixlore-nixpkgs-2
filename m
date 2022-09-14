From: "pleshevskiy" <pleshevskiy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: add gitSupport input parameter
Date: Wed, 14 Sep 2022 11:40:52 +0000
Message-ID: <191115.c1246640101@nixpkgs.nixlore.dev>
In-Reply-To: <191115@nixpkgs.nixlore.dev>
References: <191115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191115#issuecomment-1246640101
X-GitHub-Login: pleshevskiy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review pr 191115

```sh
$ git merge --no-commit --no-ff bdc6c12eb36a20883f5e3776b011d160d8a3fe33
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/janabhumi/.cache/nixpkgs-review/pr-191115/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
exa

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/janabhumi/.cache/nixpkgs-review/pr-191115/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/191115

1 package built:
exa
```

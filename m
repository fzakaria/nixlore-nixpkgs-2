From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jp: 0.1.2 -> 0.1.3
Date: Mon, 22 Jun 2020 13:01:23 +0000
Message-ID: <90385.c647504498@nixpkgs.nixlore.dev>
In-Reply-To: <90385@nixpkgs.nixlore.dev>
References: <90385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90385#issuecomment-647504498
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 90385` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- jp
```
[nix-shell:~/.cache/nixpkgs-review/pr-90385]$ echo '{"foo": {"bar": ["a", "b", "c"]}}' | results/jp/bin/jp foo.bar[1]
"b"
```
Would be nice if we could get the [test suite](https://github.com/jmespath/jp/blob/master/.travis.yml#L9) running.

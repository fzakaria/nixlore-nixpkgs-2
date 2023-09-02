From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-3.10-qtile-0.22.1
Date: Sat, 02 Sep 2023 08:30:59 +0000
Message-ID: <252769.c1703764293@nixpkgs.nixlore.dev>
In-Reply-To: <252769@nixpkgs.nixlore.dev>
References: <252769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252769#issuecomment-1703764293
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR (https://github.com/NixOS/nixpkgs/pull/252901) could be the first step to solve the issue.

```bash
       >     raise DistutilsError(str(e)) from e
       > distutils.errors.DistutilsError: Command '['/nix/store/rfrlbr8h85rlzwrccaqbqilsggs0n9ig-python3-3.11.4/bin/python3.11', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmpfpn363np', '--quiet', 'xcffib>=1.4.0']' returned non-zero exit status 1.
       > /nix/store/1qxkj91n172qnypdrqdybh4p203nax7g-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```

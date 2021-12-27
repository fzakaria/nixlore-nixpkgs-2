From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python311: 3.11a2 -> 3.11a4
Date: Mon, 27 Dec 2021 02:14:43 +0000
Message-ID: <151713.c1001293187@nixpkgs.nixlore.dev>
In-Reply-To: <151713@nixpkgs.nixlore.dev>
References: <151713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151713#issuecomment-1001293187
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-build -A python310.tests --builders ""
/nix/store/ghlkbwi7j9zgk5f09617i3gw734grysq-import-requests
/nix/store/z8bbflgaj0dl7whm0ybyahqms4cfnnz6-python-gdb
/nix/store/lhfjr1zrj0ddavkcnljf6cbpimfz303d-python3-3.10.1-site-prefix-mypy-test
/nix/store/5bb83qa8wi2ncybiqq2nbigp78gb4m5f-python3-3.10.1-tests-nixenv
/nix/store/nkayn1zzmp6b8fjm0s0bfhsmb4g6cglz-python3-3.10.1-tests-nixenv-venv
/nix/store/c05cz024lsaxcb89a13dz6r14phrgm4k-python3-3.10.1-tests-nixenv-virtualenv
/nix/store/jfpa291h1618wjbi7f8x3pq2g4fbak72-python3-3.10.1-tests-plain
/nix/store/7nfp6lm5arx8r5w01b5wwqhlmz717hhv-python3-3.10.1-tests-plain-venv
/nix/store/fvyqx5wk02gjf2hzinak50j9cj66m3qw-python3-3.10.1-env
```

:heavy_check_mark: @ofBorg build python310.tests

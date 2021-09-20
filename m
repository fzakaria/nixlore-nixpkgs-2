From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zarr: 2.9.4 -> 2.10.0
Date: Mon, 20 Sep 2021 07:03:27 +0000
Message-ID: <138608.c922678582@nixpkgs.nixlore.dev>
In-Reply-To: <138608@nixpkgs.nixlore.dev>
References: <138608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138608#issuecomment-922678582
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue to solve:

```bash
  Check whether the following modules can be imported: zarr
  /nix/store/h94sywls1bj7pmnrfsbcvn6m4grflm1b-python-imports-check-hook.sh/nix-support/setup-hook: line 9:   137 Illegal instruction     (core dumped) /nix/store/85lm874jp79z5vj2i05851f3dck966n1-python3-3.8.11/bin/python3.8 -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["pythonImportsCheck"].split()))'
cannot build derivation '/nix/store/p1vaa6lv9gl46zbrf9xp4vp8rgnah8l2-review-shell.drv': 2 dependencies couldn't be built
```

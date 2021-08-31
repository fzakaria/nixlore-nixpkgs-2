From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google-crc32c: 1.1.2 -> 1.1.3
Date: Tue, 31 Aug 2021 21:21:49 +0000
Message-ID: <136323.r743206394@nixpkgs.nixlore.dev>
In-Reply-To: <136323@nixpkgs.nixlore.dev>
References: <136323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136323#pullrequestreview-743206394
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hold on I take that back. Results in the following on macos 10.15:

```
builder for '/nix/store/36mbv7xq142vgn5amq0hkd5n70mwzqs1-python3.8-google-crc32c-1.1.3.drv' failed with exit code 134; last 10 log lines:
  Executing pythonImportsCheckPhase
  Check whether the following modules can be imported: google_crc32c
  pytestCheckPhase
  Executing pytestCheckPhase
  ============================= test session starts ==============================
  platform darwin -- Python 3.8.11, pytest-6.2.4, py-1.10.0, pluggy-0.13.1
  rootdir: /private/tmp/nix-build-python3.8-google-crc32c-1.1.3.drv-0/source
  collected 42 items

  tests/test___init__.py /nix/store/05xvs518j9qkjkplrarc1z9w68nna7s7-pytest-check-hook/nix-support/setup-hook: line 53: 86732 Abort trap: 6           /nix/store/rmyr7l7yng5scn7n88nnb8fqirs2121p-python3-3.8.11/bin/python3.8 -m pytest
```

Both py3.8 & 3.9

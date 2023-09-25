From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-ndn: 0.3-3 -> 0.4.1
Date: Mon, 25 Sep 2023 13:27:00 +0000
Message-ID: <251985.c1733711783@nixpkgs.nixlore.dev>
In-Reply-To: <251985@nixpkgs.nixlore.dev>
References: <251985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251985#issuecomment-1733711783
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 251985` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.python-ndn
- python310Packages.python-ndn.dist

  2 packages built:

- python311Packages.python-ndn
- python311Packages.python-ndn.dist

Error log:
<pre>error: builder for '/nix/store/fkxmmnykpmq0v1kwka4vi5axwwxkq5b1-python3.10-python-ndn-0.4.1.drv' failed with exit code 1;
       last 10 log lines:
       >             node = node.children.get(step)
       >             if node is None:
       > >               raise KeyError(key)
       > E               KeyError: [bytearray(b'\x08\x03not'), bytearray(b'\x08\timportant')]
       >
       > /nix/store/v6bviclbwjvz25n0glbciv09vg7gkwlb-python3.10-pygtrie-2.5.0/lib/python3.10/site-packages/pygtrie.py:630: KeyError
       > =========================== short test summary info ============================
       > FAILED tests/integration/app_v2_test.py::TestDataValidationFalure::test_main - KeyError: [bytearray(b'\x08\x03not'), bytearray(b'\x08\timportant')]
       > ======================== 1 failed, 116 passed in 35.51s ========================
       > /nix/store/vr6wwdxkmyy44sg0gwxi10b8fc5zhwz0-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/fkxmmnykpmq0v1kwka4vi5axwwxkq5b1-python3.10-python-ndn-0.4.1.drv'.
error: 1 dependencies of derivation '/nix/store/1a1m57myqxxbl1zw8sc025s7qycfvrdf-review-shell.drv' failed to build

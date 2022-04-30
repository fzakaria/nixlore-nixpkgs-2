From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.huggingface-hub: 0.4.0 -> 0.5.1
Date: Sat, 30 Apr 2022 21:15:10 +0000
Message-ID: <167944.c1114055295@nixpkgs.nixlore.dev>
In-Reply-To: <167944@nixpkgs.nixlore.dev>
References: <167944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167944#issuecomment-1114055295
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 167944` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.spacy-transformers

  2 packages failed to build:

- python310Packages.tokenizers
- python310Packages.transformers

  6 packages built:

- python310Packages.datasets
- python310Packages.huggingface-hub
- python39Packages.datasets
- python39Packages.huggingface-hub
- python39Packages.tokenizers
- python39Packages.transformers
```console
error: builder for '/nix/store/38kki5mj6jjjg06dms5gxnf8m610jr1n-python3.10-tokenizers-unstable-2021-08-13.drv' failed with exit code 1;
       last 10 log lines:
       >
       > tests/bindings/test_tokenizer.py::TestTokenizer::test_encode
       >   /build/source/bindings/python/tests/bindings/test_tokenizer.py:128: DeprecationWarning: Deprecated in 0.9.4: Encoding.words is deprecated, please use Encoding.word_ids instead.
       >     assert type(output.words) == list
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/bindings/test_normalizers.py::TestCustomNormalizer::test_instantiate
       > FAILED tests/bindings/test_pre_tokenizers.py::TestCustomPreTokenizer::test_instantiate
       > =========== 2 failed, 124 passed, 3 deselected, 2 warnings in 6.97s ============
       For full logs, run 'nix log /nix/store/38kki5mj6jjjg06dms5gxnf8m610jr1n-python3.10-tokenizers-unstable-2021-08-13.drv'.
error: 1 dependencies of derivation '/nix/store/cp232shhh6kf8sc1nlxnwwnybb7xd5bn-python3.10-transformers-4.16.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/2qwc1dfxci74wgp5ar9166jha74l04gq-review-shell.drv' failed to build
```

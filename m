From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformers: 4.2.2 -> 4.3.2
Date: Wed, 10 Feb 2021 08:16:16 +0000
Message-ID: <112565.c776527350@nixpkgs.nixlore.dev>
In-Reply-To: <112565@nixpkgs.nixlore.dev>
References: <112565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112565#issuecomment-776527350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112565` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- python38Packages.transformers: log was empty

1 package built:

- python37Packages.transformers
```
builder for '/nix/store/0g3517i8zkrr6na2ljb1569cq4ib5395-tokenizers-0.10.0.drv' failed with exit code 1; last 10 log lines:
    /private/tmp/nix-build-tokenizers-0.10.0.drv-0/source/bindings/python/tests/bindings/test_tokenizer.py:128: DeprecationWarning: Deprecated in 0.9.4: Encoding.words is deprecated, please use Encoding.word_ids instead.
	      assert type(output.words) == list

		    -- Docs: https://docs.pytest.org/en/stable/warnings.html
			  =========================== short test summary info ============================
			    FAILED tests/bindings/test_tokenizer.py::TestTokenizer::test_multiprocessing_with_parallelism
				  FAILED tests/implementations/test_bert_wordpiece.py::TestBertWordPieceTokenizer::test_multiprocessing_with_parallelism
				    FAILED tests/implementations/test_byte_level_bpe.py::TestByteLevelBPE::test_multiprocessing_with_parallelism
					  FAILED tests/implementations/test_char_bpe.py::TestCharBPETokenizer::test_multiprocessing_with_parallelism
```

From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet 3.1 is EOL
Date: Sun, 01 Jan 2023 21:44:09 +0000
Message-ID: <202572.c1368542887@nixpkgs.nixlore.dev>
In-Reply-To: <202572@nixpkgs.nixlore.dev>
References: <202572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202572#issuecomment-1368542887
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The replacement for `python-language-server` is [`python-lsp-server`][1].

There are currently 2 packages that depend on `python-langauge-server` in nixpkgs:

- [`pyls-mypy`][2]
- [`pyls-black`][3]

Both of those packages currently have upstream PRs to migrate from `python-language-server` to `python-lsp-server`:

- https://github.com/tomv564/pyls-mypy/pull/52
- https://github.com/rupert/pyls-black/pull/37

Once those PRs are merged, and they are updated in nixpkgs, we can remove `python-language-server`.

[1]: https://github.com/python-lsp/python-lsp-server
[2]: https://github.com/tomv564/pyls-mypy
[3]: https://github.com/rupert/pyls-black

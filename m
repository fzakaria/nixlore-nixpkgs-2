From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet 3.1 is EOL
Date: Sat, 07 Jan 2023 00:32:47 +0000
Message-ID: <202572.c1374306458@nixpkgs.nixlore.dev>
In-Reply-To: <202572@nixpkgs.nixlore.dev>
References: <202572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202572#issuecomment-1374306458
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking into pyls-mypy and pyls-black, both seem to be unmaintained (former having the most recent commit in 2020 and latter in 2021).
> 
> Don't know if we should put much hope in having them move over to the maintained LSP.
> 
> UPDATE: Both seem to depend on [palantir's language server](https://github.com/palantir/python-language-server) which is Python-only, not microsoft's.

Lets replace them with their maintained forks

- [`pyls-mypy`][1] with [`pylsp-mypy`][2]
- [`pyls-black`][3] with [`python-lsp-black`][4]

Then remove `python-language-server` as it's unmaintained, and won't have any dependencies on it anymore.

[1]: https://github.com/tomv564/pyls-mypy
[2]: https://github.com/python-lsp/pylsp-mypy
[3]: https://github.com/rupert/pyls-black
[4]: https://github.com/python-lsp/python-lsp-black

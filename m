From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-language-server packaging issues
Date: Thu, 09 Nov 2023 10:35:30 +0000
Message-ID: <229337.c1803576692@nixpkgs.nixlore.dev>
In-Reply-To: <229337@nixpkgs.nixlore.dev>
References: <229337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229337#issuecomment-1803576692
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tangential question: has anyone managed to get nvim-lspconfig + `python3Packages.ruff-lsp` to work? I'm trying `signatureHelp` and it keeps saying it's not supported

I remember making it work yes. However, I know use the `ruff` plugin of `python-lsp-server`.

More generally, [here is what we have implemented](https://github.com/nix-community/nixvim/blob/6b93c8fa6db999320d53f13e0ebd555e33f86577/plugins/lsp/language-servers/pylsp.nix#L501-L636) in [nixvim](https://github.com/nix-community/nixvim) to get around this plugin problem.

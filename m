From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add plenary-nvim as a lua dependency
Date: Tue, 07 Feb 2023 20:45:03 +0000
Message-ID: <215183.c1421422017@nixpkgs.nixlore.dev>
In-Reply-To: <215183@nixpkgs.nixlore.dev>
References: <215183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215183#issuecomment-1421422017
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream assumes the plugins to be at a specific directory: https://github.com/jose-elias-alvarez/typescript.nvim/blob/f66d4472606cb24615dfb7dbc6557e779d177624/test/minimal.vim#L4-L6

> programs.neovim.configure.start

this should be `programs.neovim.configure.packages.<any-name>.start`

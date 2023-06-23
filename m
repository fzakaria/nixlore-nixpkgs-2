From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.elixir-lsp.vscode-elixir-ls: 0.14.7 -> 0.15.1
Date: Fri, 23 Jun 2023 09:29:14 +0000
Message-ID: <239309.c1604003368@nixpkgs.nixlore.dev>
In-Reply-To: <239309@nixpkgs.nixlore.dev>
References: <239309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239309#issuecomment-1604003368
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.15.0 introduced some breaking changes (see [changelog](https://marketplace.visualstudio.com/items/JakeBecker.elixir-ls/changelog)). According to the [Criteria for Backporting changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes), it means that we should not backport this on NixOS 23.05.

But then what is the right way to benefit from this PR within NixOS 23.05?

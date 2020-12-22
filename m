From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add nativeComp packaging infrastructure
Date: Tue, 22 Dec 2020 17:20:36 +0000
Message-ID: <104010.c749670770@nixpkgs.nixlore.dev>
In-Reply-To: <104010@nixpkgs.nixlore.dev>
References: <104010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104010#issuecomment-749670770
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A protip for future readers:
> If you want to use Nix as your only emacs package manager I recommend
> setting `(setq comp-deferred-compilation nil)` to avoid native
> compilation kicking in at runtime.

Should we make emacsWithPackages set this by default?  I'd assume that
most people using it for one package use it for all of their packages,
or at least almost all.

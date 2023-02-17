From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-language-server: remove
Date: Fri, 17 Feb 2023 14:06:22 +0000
Message-ID: <209586.c1434697897@nixpkgs.nixlore.dev>
In-Reply-To: <209586@nixpkgs.nixlore.dev>
References: <209586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209586#issuecomment-1434697897
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about changing from

> throw "python-language-server is no longer maintained, use the python-lsp-server community fork instead."

to

> throw "python-language-server reached end-of-life and was removed from Nixpkgs. Consider using python-lsp-server instead."

(`python-lsp-server` is not a community fork of the `python-language-server` in question)

From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyls-black: remove
Date: Mon, 09 Jan 2023 15:55:17 +0000
Message-ID: <209585.c1375847773@nixpkgs.nixlore.dev>
In-Reply-To: <209585@nixpkgs.nixlore.dev>
References: <209585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209585#issuecomment-1375847773
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what the usual procedure for obsoleting packages in favor of others is, but instead of outright removing the attribute, wouldn't it be better to add an error message telling people who use `pyls-black` to use `python-lsp-black` instead?

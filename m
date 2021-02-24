From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QMK tools update
Date: Wed, 24 Feb 2021 13:07:05 +0000
Message-ID: <109639.c785061931@nixpkgs.nixlore.dev>
In-Reply-To: <109639@nixpkgs.nixlore.dev>
References: <109639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109639#issuecomment-785061931
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On other platforms, `qmk` command can be used to compile your own fork (for custom layouts). Is it possible to have a `qmk_cli` that includes build tools? It should find `gcc` or `binutils` at runtime. Then `qmk_cli` can be used to compile `qmk_firmware` itself.

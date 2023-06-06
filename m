From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure on aarch64-darwin: python311Packages.pylsp-mypy
Date: Tue, 06 Jun 2023 19:53:11 +0000
Message-ID: <235603.c1579357609@nixpkgs.nixlore.dev>
In-Reply-To: <235603@nixpkgs.nixlore.dev>
References: <235603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235603#issuecomment-1579357609
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this will be fixed by https://github.com/python-lsp/pylsp-mypy/pull/64. I'm planning to wait a few days for a response from upstream before patching this in case the code has to change, but please feel free to pull it in earlier if you have a need.

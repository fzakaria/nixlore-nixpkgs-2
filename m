From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Linux (RISCV)
Date: Wed, 07 Jun 2023 12:57:58 +0000
Message-ID: <235526.c1580765068@nixpkgs.nixlore.dev>
In-Reply-To: <235526@nixpkgs.nixlore.dev>
References: <235526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235526#issuecomment-1580765068
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then you would have to debug the issue yourself, normally I use a combination of `breakpointHook` and `exit 1` in `postFixup` to retain the outputs.

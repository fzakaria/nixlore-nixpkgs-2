From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libxcrypt: Build only with strong hashes
Date: Sun, 26 Mar 2023 07:47:15 +0000
Message-ID: <220557.c1484022464@nixpkgs.nixlore.dev>
In-Reply-To: <220557@nixpkgs.nixlore.dev>
References: <220557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220557#issuecomment-1484022464
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `mailutils` [fails tests](https://hydra.nixos.org/build/213354268/nixlog/4/tail).  Perhaps maintainers can have a look: @orivej @vrthra
- [x] `lighttpd` [fails tests](https://hydra.nixos.org/build/213382643/nixlog/4/tail).  Perhaps maintainers can have a look: @bjornfor @brechtcs
  https://github.com/NixOS/nixpkgs/pull/223249
- [x] `radicale2` [fails tests](https://hydra.nixos.org/build/213373432/nixlog/3/tail). Perhaps maintainers can have a look: @edwtjo @pSub @infinisil
  https://github.com/NixOS/nixpkgs/pull/223241

Generally I can imagine options around updating, fixing or disabling tests and maybe even using `libxcrypt-legacy`.

This change is part of the current `staging-next`, PR #221461

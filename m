From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vimPlugins.markdown-preview: init at 2020-09-09
Date: Wed, 23 Sep 2020 12:48:25 +0000
Message-ID: <97781.c697342013@nixpkgs.nixlore.dev>
In-Reply-To: <97781@nixpkgs.nixlore.dev>
References: <97781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97781#issuecomment-697342013
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an discussion in #83499 about making a shared `yarn.nix` just like our global `node-packages.nix`.
Another approach is that making `mkYarnPackage` accept an output hash for dependency vendor (like `buildRustPackage`).

Anyway, I'm not in favor of importing from derivation. But if so, we currently need to keep `yarn.{lock,nix}` in tree, though they are both large in size. :worried:

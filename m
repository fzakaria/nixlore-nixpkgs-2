From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Emacs refactor - Round II
Date: Mon, 19 Jun 2023 11:26:29 +0000
Message-ID: <235859.c1597012885@nixpkgs.nixlore.dev>
In-Reply-To: <235859@nixpkgs.nixlore.dev>
References: <235859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235859#issuecomment-1597012885
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this change my wrapped emacs does not include `EMACSNATIVELOADPATH`. Any idea what would cause this and how to debug/fix?

I'm using emacs-twist, I guess it has to do with the rename of `nativeComp` to `withNativeCompilation`.

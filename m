From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update ly to 0.5.0
Date: Mon, 11 Jul 2022 23:23:01 +0000
Message-ID: <150515.c1181061423@nixpkgs.nixlore.dev>
In-Reply-To: <150515@nixpkgs.nixlore.dev>
References: <150515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150515#issuecomment-1181061423
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any updates here? I'm interested to help

[I have this based on the master branch from May 12th](https://codeberg.org/wolfangaukang/nix-agordoj/src/branch/main/pkgs/ly), if you want to check out. For now, the only thing I haven't gotten to make it work was changing the language and the tty issue pointed on the comment above.

If you want to also try it with a module, [I also have this](https://codeberg.org/wolfangaukang/nix-agordoj/src/branch/main/modules/nixos/ly.nix). The xinitrc works if you use a root user, and the shell option works fine for any case.

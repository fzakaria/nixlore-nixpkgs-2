From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Fri, 17 Nov 2023 10:47:32 +0000
Message-ID: <253203.c1816143398@nixpkgs.nixlore.dev>
In-Reply-To: <253203@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#issuecomment-1816143398
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually... I just found out that adding `--prefix GIO_EXTRA_MODULES : ${glib-networking.out}/lib/gio/modules` to `wrapProgram` fixes the issue.
The Plasma change is not necessary.
(See [here](https://github.com/SuperSamus/nixpkgs/blob/a914bdc551f12de2fec955b324946f96ca7f5600/pkgs/games/am2rlauncher/default.nix).)

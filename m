From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Sat, 30 Apr 2022 06:35:21 +0000
Message-ID: <168826.c1113929790@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1113929790
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to use ``/nix/store/sjl2ykvxr3cly297mhg3d538z3c8vpl4-lrzsz-0.12.20/bin/sx`` specifically.
Maybe I was doing it wrong by using ``nix-shell``, but picocom and minicom isn't particularly intuitive when it comes to this.
I spent about 2 hours thinking the problem was that picocom couldn't read my local files. ;_;

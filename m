From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Sat, 08 Jul 2023 15:07:31 +0000
Message-ID: <212328.c1627372672@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#issuecomment-1627372672
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/1qqp6bn3xi2xd42ww2wrd2ih1vl9kgzy-flutter-engine-source-d44b5a94c976fbb65815374f61ab5392a220b084.drv':
>          specified: sha256-oj4vEl6bX1tyoC+0tDKI+9hHxt1OegbnIjcs+jhWbu0=
>             got:    sha256-nlJZ+pLqLB+yAlJu633MS1RVfnQyWBO0VBvWmI7dNRI=
> ```
> 
> log: https://paste.sr.ht/~flafy/f91b5763887b08eb427f38f71875935e0addd848
> 
> I tried buliding with `nix build github:ExpidusOS/nixpkgs/flutter-engine/init#flutter-engine -L` but it seems to have failed fetching reproducibly*.

I updated the hash already, it just took me some time.

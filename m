From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] python3Packages.paramiko: 2.7.1 -> 2.7.2, python3Packages.sshtunnel: 0.3.1 -> 0.4.0
Date: Tue, 12 Jan 2021 18:17:58 +0000
Message-ID: <109068.rc555979255@nixpkgs.nixlore.dev>
In-Reply-To: <109068.rc555584793@nixpkgs.nixlore.dev>
References: <109068@nixpkgs.nixlore.dev> <109068.rc555584793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109068#discussion_r555979255
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
> @@ -14,20 +13,13 @@
> [...]
> -  patches = [
> -    # fix RSA key loading with cryptography 3.1, remove >2.7.1
> -    (fetchpatch {
> -      url = "https://github.com/paramiko/paramiko/commit/81064206bf3cec2ca4372257ff138481e1227b91.patch";
> -      sha256 = "01b87ffgyvd6rilp1w1kf7lk29z706ch39nwl21ifklqpjhmazww";
> -    })
> -  ];
>    checkInputs = [ invoke pytest mock pytest-relaxed ];

sure, if there's issues when updating again, we can revist this, but I don't think it's harming anything as tests are being ran.

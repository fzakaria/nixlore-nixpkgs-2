From: "wishfort36" <wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herbe: init at 1.0.0
Date: Wed, 30 Dec 2020 10:03:57 +0000
Message-ID: <107892.c752399530@nixpkgs.nixlore.dev>
In-Reply-To: <107892@nixpkgs.nixlore.dev>
References: <107892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107892#issuecomment-752399530
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `"PREFIX=$(out)"` is the [preferred](https://nixos.org/manual/nixpkgs/stable/#build-phase) way of making makefiles install to the nix store, so I've changed it to that, from having it set both `PREFIX` and `DESTDIR`.

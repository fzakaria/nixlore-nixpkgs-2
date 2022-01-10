From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/modules: optimize byName
Date: Mon, 10 Jan 2022 13:02:08 +0000
Message-ID: <152046.c1008852090@nixpkgs.nixlore.dev>
In-Reply-To: <152046@nixpkgs.nixlore.dev>
References: <152046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152046#issuecomment-1008852090
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm with nginx, specialisation, installer.simple (modulo channel source change; `nix-diff` is amazing)

It seems that we don't have an established method for testing polyfills, but I don't think it's important enough to require this, unless you expect to add many more.

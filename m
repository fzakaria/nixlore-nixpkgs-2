From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-slack: 1.4.0 -> 1.6.1
Date: Wed, 21 Oct 2020 21:07:51 +0000
Message-ID: <97598.c713878243@nixpkgs.nixlore.dev>
In-Reply-To: <97598@nixpkgs.nixlore.dev>
References: <97598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97598#issuecomment-713878243
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@georgyo the thing with `node2nix` in the way that it is used here is, it does not pull in dependency version quite as specified in `package.json` and `package-lock.json` so using it to generate a working `node-packages.nix`, the stars and the npmjs repository and all the ancient gods have to agree that now is the time that it shall maybe work.
To make this more stable, the package would probably have to be rewritten, for which I currently lack the time, or node2nix would have to adjust / fix it's behavior in these cases.

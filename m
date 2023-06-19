From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml changed semantics in 23.05
Date: Mon, 19 Jun 2023 19:16:59 +0000
Message-ID: <237521.c1597645031@nixpkgs.nixlore.dev>
In-Reply-To: <237521@nixpkgs.nixlore.dev>
References: <237521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237521#issuecomment-1597645031
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah that's definitely not intentional, at least from Nixpkgs side. It's unfortunate that we depend on a third-party for this..

We could pin `tomlkit` to prevent such breakages, but we should definitely have a test case that covers this breakage.

From: "florentc" <florentc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlaplus18: init at 1.8.0
Date: Wed, 10 Aug 2022 14:49:31 +0000
Message-ID: <185499.c1210784502@nixpkgs.nixlore.dev>
In-Reply-To: <185499@nixpkgs.nixlore.dev>
References: <185499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185499#issuecomment-1210784502
X-GitHub-Login: florentc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I have two questions:
- why not update the existing package from 1.7.2 to 1.8?
- is the alias `tlarepl` for the new `tlc2.REPL` the "official" alias given by other distributions? I am asking because the Nix version of `tlaplus` used to provide aliases that were not the same as what everybody else uses (e.g. `tla2sany` instead of `tlasany`) so I think it would be nice if we made sure everybody uses `tlarepl` (and not another name such as `tlcrepl` for example).

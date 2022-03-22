From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Tue, 22 Mar 2022 19:12:07 +0000
Message-ID: <152113.c1075531035@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1075531035
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did a nasty workaround of `chown` and `chmod` directly on the Resolve store path.

You should never manually change the nix store!

> Since the license activation is stored in the Nix store (and not in `$HOME/.local/share/DavinciResolve`

Best thing would be to convince them to change the location to `$HOME`. Can you write the support?

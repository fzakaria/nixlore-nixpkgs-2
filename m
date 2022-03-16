From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: Why is `-lncurses` added to `LIBS` in `python3-config`?
Date: Wed, 16 Mar 2022 11:30:31 +0000
Message-ID: <158256.c1069025872@nixpkgs.nixlore.dev>
In-Reply-To: <158256@nixpkgs.nixlore.dev>
References: <158256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158256#issuecomment-1069025872
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this is an old hack for the readline support: https://github.com/NixOS/nixpkgs/blob/8c0b7e4ad2c23b3bb9c71c431520096d4361942f/pkgs/development/interpreters/python/3.1/default.nix#L73
It's possible that you can just remove it.

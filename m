From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: set meta.mainProgram
Date: Sun, 25 Apr 2021 23:17:20 +0000
Message-ID: <120662.c826406126@nixpkgs.nixlore.dev>
In-Reply-To: <120662@nixpkgs.nixlore.dev>
References: <120662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120662#issuecomment-826406126
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a great idea. This will need a minor change to our meta validation code:

https://github.com/NixOS/nixpkgs/blob/ddea0864b61fb817c6c562a4133547ac9413068b/pkgs/stdenv/generic/check-meta.nix#L205

adding a new field named `mainProgram` of the type str.

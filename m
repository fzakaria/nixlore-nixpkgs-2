From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expressions using `builtins.fromTOML` + `builtins.readFile` can't be evaluated on the installer image.
Date: Sun, 29 May 2022 08:57:10 +0000
Message-ID: <175125.c1140406337@nixpkgs.nixlore.dev>
In-Reply-To: <175125@nixpkgs.nixlore.dev>
References: <175125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175125#issuecomment-1140406337
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this behaviour was introduced in Nix 2.6.0 with https://github.com/NixOS/nix/pull/1643.

From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Alternative lisp modules
Date: Mon, 25 Apr 2022 22:39:39 +0000
Message-ID: <170149.c1109110011@nixpkgs.nixlore.dev>
In-Reply-To: <170149@nixpkgs.nixlore.dev>
References: <170149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170149#issuecomment-1109110011
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `builtins.fetchTarball` supposed to be avoided? It seems to force some eager evaluation of the `src` attribute. The CI was complaining about it. `pkgs.fetchurl` doesn't have this problem.

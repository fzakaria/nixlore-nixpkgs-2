From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Sun, 23 Jan 2022 22:48:54 +0000
Message-ID: <155851.c1019583801@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1019583801
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Hmm, Yes that might a better default by providing more things out of the box. I will experiment with that - I have some ideas on how to handle `.asd` files that popped up while trying to build `cl-opengl/es2`. Though with a lot of packages in a wrapper things might get ugly with them. But maybe some error checking could be done on the Nix side to block such scenarios.

Probably on the generator side too…

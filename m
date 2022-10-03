From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules-new: bring over changes from recent nix-cl
Date: Mon, 03 Oct 2022 12:50:39 +0000
Message-ID: <193754.c1265393052@nixpkgs.nixlore.dev>
In-Reply-To: <193754@nixpkgs.nixlore.dev>
References: <193754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193754#issuecomment-1265393052
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Uthar I can also have Hydra build a different Nix expression if you like e.g. you could fork the `lispnix` package and I could point it there. Just now all it does is build `lispPackages_new.sbclPackages` but it could be anything.

Hydra has support for "declarative jobsets" where all this configuration can be defined in a Git repo and updated there. I just haven't quite gotten around to remembering how all that works so I'm manually setting up the jobs right now.

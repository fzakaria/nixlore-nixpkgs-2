From: "teu5us" <teu5us@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reusing quicklisp-to-nix
Date: Fri, 17 Dec 2021 09:33:12 +0000
Message-ID: <150941.c996569668@nixpkgs.nixlore.dev>
In-Reply-To: <150941@nixpkgs.nixlore.dev>
References: <150941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150941#issuecomment-996569668
X-GitHub-Login: teu5us
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a shell for this [here](https://github.com/teu5us/ql-to-nix-shell).

`ql-to-nix.lisp` is edited to check if the requested package exists in the nixpkgs tree and skip it when called with argument `--local`.
`top-package.emb` is edited to accept `buildLispPackage` as an argument.

Seems to work, but I have not tested it with something requiring overrides like in `quicklisp-to-nix-overrides.nix`.

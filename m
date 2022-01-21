From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Fri, 21 Jan 2022 14:20:56 +0000
Message-ID: <155851.c1018545352@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1018545352
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Though now it's redundant with the `extras` mechanism in `ql.nix`. Meaning *some* customizations can be done in either `ql.nix` or `packages.nix`. Hmmm not sure what to do about that. Myself I would keep non-QL packages in `packages.nix`, and trivial fixes to QL packages (addded native library etc.) in `ql.nix`.

Which is also more or less what is done now (which is surely a good thing)

Do I understand correctly that you trust Quicklisp dependency data?

(Hmm, now if only I understood how to combine your code with binary-cache-friendlyness/precompilation, it could indeed be attractive to just replace lispPackages with that)

From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: enable AOT native-comp for emacs lisp
Date: Sun, 09 Oct 2022 21:09:21 +0000
Message-ID: <194281.c1272628673@nixpkgs.nixlore.dev>
In-Reply-To: <194281@nixpkgs.nixlore.dev>
References: <194281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194281#issuecomment-1272628673
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I give up making a setup hook for native-comp because I cannot figure out how to put everything needed by native-comp into a hook, e.g. [these lines](https://github.com/NixOS/nixpkgs/blob/9bb7ee9867037d75ed05af89b10fba8330bc3786/pkgs/build-support/emacs/generic.nix#L71-L75). I will leave that for future contributors.

I make native-comp conditionally depend on `emacs.nativeComp`.

I suggest we merge this for now and transfer it to a hook when the hook is implemented.

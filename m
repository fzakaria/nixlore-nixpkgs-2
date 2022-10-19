From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: enable AOT native-comp for emacs lisp
Date: Wed, 19 Oct 2022 12:50:19 +0000
Message-ID: <194281.c1283964971@nixpkgs.nixlore.dev>
In-Reply-To: <194281@nixpkgs.nixlore.dev>
References: <194281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194281#issuecomment-1283964971
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I give up making a setup hook for native-comp because I cannot figure out how to put everything needed by native-comp into a hook, e.g. [these lines](https://github.com/NixOS/nixpkgs/blob/9bb7ee9867037d75ed05af89b10fba8330bc3786/pkgs/build-support/emacs/generic.nix#L71-L75). I will leave that for future contributors.

Is this not already solved in a general way by the current emacs infrastructure/emacs-overlay. All my emacs packages (except `mu4e`) are AOT-compiled already, and I can't imagine someone added AOT compilation to all those packages seperately.

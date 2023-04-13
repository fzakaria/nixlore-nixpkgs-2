From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbcl: cleanup old versions
Date: Thu, 13 Apr 2023 08:54:38 +0000
Message-ID: <209024.c1506596061@nixpkgs.nixlore.dev>
In-Reply-To: <209024@nixpkgs.nixlore.dev>
References: <209024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209024#issuecomment-1506596061
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@storvik Hmm, the latest snapshot from development branch might fix the current SBCL compatibility issue (it is Esrap-induced, not «internal»), but if you as the maintainer find the current latest upstream snapshot not good enough for considering useful-frozen state, I think you can just drop the package with little ceremony. 

I think there are many Lisp packages that are useful with no upstream changes, so as you find the current upstream state not useful as is, please state this too in the removal message.

(Feel free to @-mention me for a not-immediate but bounded-delay merge)

(Checking what is our special-needs SBCL version story after the refactoring is a useful thing in itself, in my opinion…)

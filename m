From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: Build emacs packages on Hydra
Date: Wed, 24 Aug 2022 04:18:12 +0000
Message-ID: <188110.c1225170561@nixpkgs.nixlore.dev>
In-Reply-To: <188110@nixpkgs.nixlore.dev>
References: <188110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188110#issuecomment-1225170561
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit the numbers.

Could we also build `emacs-nox`'s packages on hydra? This will cover another major user case.

Sure, this will double the number of emacs packages needing to be built, and the total will be about 11k. That number is about half of number of haskell packages in nixpkgs, which is 17k. I hear from a friend that on riscv haskell packages take about 2/3 of the totoal time when the whole nixpkgs is rebuilt. Assuming the build time of emacs packages is much shorter than that of haskell ones, adding `emacs-nox`'s packages looks feasible to me.

Admittedly, current system of emacs packages in nixpkgs should be improved to prepare for new variants, e.g. `emacsPgtk`. But we can improve that when waiting for the release of `emacsPgtk`.

What do you think?

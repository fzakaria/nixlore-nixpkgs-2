From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] [treewide]: drop some packages that have been broken for over a year
Date: Sat, 20 Feb 2021 16:40:32 +0000
Message-ID: <106625.c782712185@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625#issuecomment-782712185
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the alias will need to be a separate commit then from removing the expression.

If you want to see if there is an older package you can use `git log --grep`. Sure, sometimes one may not be able to find a package but I really do not think it is worth us spending more time on packages that are broken for the small chance somebody someday will want to pick it up again.

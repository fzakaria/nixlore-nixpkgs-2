From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] [treewide]: drop some packages that have been broken for over a year
Date: Sat, 20 Feb 2021 18:22:18 +0000
Message-ID: <106625.c782727671@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625#issuecomment-782727671
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want to see if there is an older package you can use `git log --grep`.

Perhaps we could put this in the documentation somewhere.

> I really do not think it is worth us spending more time on packages that are broken for the small chance somebody someday will want to pick it up again.

Agree. While Nixpkg's size is impressive, we do need to have some baseline quality and a 1-year timeout for broken packages seems reasonable to me.

From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs refactor
Date: Tue, 30 May 2023 03:15:58 +0000
Message-ID: <233301.c1567704198@nixpkgs.nixlore.dev>
In-Reply-To: <233301@nixpkgs.nixlore.dev>
References: <233301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233301#issuecomment-1567704198
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is preferrable to add emacs-pgtk when 29 becomes officially stable. After all, afaicr there is no emacs28-pgtk.

That's only because pgtk is a new thing in 29. I'd like for users to have _some_ ability to use pgtk on 23.05, even if it means using a pre-release.
We can always backport the stable release when that finally happens.

We can deal with pgtk separately though.

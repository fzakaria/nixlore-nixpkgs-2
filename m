From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol: use gitlab source, clean up
Date: Tue, 19 Oct 2021 21:54:08 +0000
Message-ID: <142236.c947134821@nixpkgs.nixlore.dev>
In-Reply-To: <142236@nixpkgs.nixlore.dev>
References: <142236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142236#issuecomment-947134821
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gitlab has a interface which makes it easier to look at the code

You can point to this in meta.homepage.  (Or, to an actual home page which presumably links to the code browser.)  src is for downloading the code, not telling people where to look at it in a web browser.

> And it's more idiomatic

It is not more idiomatic.  For it to be idiomatic, it would have to be in line with existing practice, and nixpkgs we very frequently use tarballs when they are available.

See also #124974.

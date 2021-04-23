From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixFlakes: enable flakes
Date: Fri, 23 Apr 2021 03:09:04 +0000
Message-ID: <120141.c825354446@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141#issuecomment-825354446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The nixFlakes attribute is already mentioned in a lot of blog posts etc. For people who want to try flakes, removing the nixFlakes attribute would downgrade the UX even more.

It would be an alias to nixUnstable which would work for almost anyone.

> Maybe a case could be made for having a nix-experimental attribute that enables all the experimental features by default.

That would break at least nix search for people who avoid flakes because they are still using channels or niv.

I am required to use nixUnstable because of https://github.com/NixOS/nix/issues/4664 but using flakes for doing development is a pain and using yet another lock file is also not great.

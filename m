From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: unbreak by adding some more explicit dependencies
Date: Mon, 25 Apr 2022 14:30:08 +0000
Message-ID: <170106.c1108653022@nixpkgs.nixlore.dev>
In-Reply-To: <170106@nixpkgs.nixlore.dev>
References: <170106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170106#issuecomment-1108653022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [hydra.nixos.org/build/174145302](https://hydra.nixos.org/build/174145302) has been broken for roughly a week. I suspect these dependencies used to be found transitively but are now missing due to some downstream change.

Yes, that can be the case. I actually removed some dependencies from several packages I adopted the last python-updates run because they where unused in that packages which can obviously cause downstream failures. I couldn't really run nixpkgs-review on those changes because the rebuild amount was just to big.

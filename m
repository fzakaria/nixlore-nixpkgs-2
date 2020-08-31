From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin: remove from nixpkgs
Date: Mon, 31 Aug 2020 16:46:09 +0000
Message-ID: <96610.c683897121@nixpkgs.nixlore.dev>
In-Reply-To: <96610@nixpkgs.nixlore.dev>
References: <96610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96610#issuecomment-683897121
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be good to mention this in the release notes and to also add `deepin = throw "...";` to `aliases.nix`.

Yeah. This shouldn't have been merged without using

* mkRemovedOptionModule
* a throw
* a release note with the motivation

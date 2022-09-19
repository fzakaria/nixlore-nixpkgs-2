From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Mon, 19 Sep 2022 09:34:21 +0000
Message-ID: <191171.r1111902148@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#pullrequestreview-1111902148
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we're settling for a shallow check? That seems unsatisfactory and won't catch common mistakes like `maintainers = [ "J. Doe" ];`

Why is the deep check with the module system off the table? Is the performance impact big? Did anyone measure it? Would yants be better?

From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ipython: 7.17 -> 7.16.1 (downgrade on Python 3.6 for compatibility)
Date: Tue, 15 Sep 2020 07:19:17 +0000
Message-ID: <98024.c692519056@nixpkgs.nixlore.dev>
In-Reply-To: <98024@nixpkgs.nixlore.dev>
References: <98024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98024#issuecomment-692519056
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I didn't notice that, thanks. (I still see `isPy35` defined in `pkgs/top-level/python-packages.nix` and used in various places, but I guess it's just always false then.)

I've added a duplicate expression for 7.16 and plugged it into `python36Packages`, and changed the commit message accordingly.

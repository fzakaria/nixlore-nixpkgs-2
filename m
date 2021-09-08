From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Screenshot Tool doesn't work without `gjs` installed
Date: Wed, 08 Sep 2021 20:38:39 +0000
Message-ID: <136112.c915553483@nixpkgs.nixlore.dev>
In-Reply-To: <136112@nixpkgs.nixlore.dev>
References: <136112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136112#issuecomment-915553483
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for me installing gjs in system packages made it work immediately.

Just looked at the code, and they are doing something like `spawn("gjs …")`. Thus, it will be found if on your path.

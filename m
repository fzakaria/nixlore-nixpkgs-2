From: "alpha-bit" <alpha-bit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: startx display manager does not support autoLogin.
Date: Sat, 18 Jun 2022 23:18:25 +0000
Message-ID: <177924.c1159580584@nixpkgs.nixlore.dev>
In-Reply-To: <177924@nixpkgs.nixlore.dev>
References: <177924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177924#issuecomment-1159580584
X-GitHub-Login: alpha-bit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed that in the manual https://nixos.org/manual/nixos/stable/index.html#sec-x11-auto-login it says explicitly:

  "Every display manager in NixOS supports auto-login."

O.o ... While missing a ::: Except displayManager.startx, which does not yet support auto-login. :(

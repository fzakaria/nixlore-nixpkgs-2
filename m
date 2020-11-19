From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: password-store forces to use dmenu.
Date: Thu, 19 Nov 2020 10:03:49 +0000
Message-ID: <104249.c730264533@nixpkgs.nixlore.dev>
In-Reply-To: <104249@nixpkgs.nixlore.dev>
References: <104249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104249#issuecomment-730264533
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for that is that `passmenu` is a part of the package itself and `dmenu` is required to have it working. Installing `rofi-pass` as well should be sufficient.

Or is your problem that you really don't want to have `dmenu` in your runtime closure because you don't need it?

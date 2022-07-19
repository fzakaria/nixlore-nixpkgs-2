From: "roxifas" <roxifas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flameshot clipboard doesn't work in sway.
Date: Tue, 19 Jul 2022 14:02:18 +0000
Message-ID: <181759.c1189093719@nixpkgs.nixlore.dev>
In-Reply-To: <181759@nixpkgs.nixlore.dev>
References: <181759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181759#issuecomment-1189093719
X-GitHub-Login: roxifas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also had this issue on X11 with bspwm with flameshot 11.0.0, pinning to version 12.1.0 from unstable nixpkgs resolved it for me.
It's possible this is a flameshot bug: https://github.com/flameshot-org/flameshot/issues/2626
There are also a few other clipboard related issues in the flameshot repo but they seem to be for non-linux OSes.

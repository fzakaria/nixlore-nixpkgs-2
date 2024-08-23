From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphical-session.target doesn't always start when running wayland sessions
Date: Fri, 23 Aug 2024 17:12:42 +0000
Message-ID: <169143.c2307491427@nixpkgs.nixlore.dev>
In-Reply-To: <169143@nixpkgs.nixlore.dev>
References: <169143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169143#issuecomment-2307491427
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not explicitly, that would be madness. (Relying on so many places to do the  same and do it right. In fact sway homemanmager starts the `graphical-session.target` but doesn't stop it at the end.)

In my opinion any wayland-session command should have have a generic wayland session wrapper that handles that. Literally the same way xsession is already handled.

I see no reason why that shouldn't be best. I should perhaps try to work on that. But my Nix foo is still weak and I don't have time...

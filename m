From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphical-session.target doesn't always start when running wayland sessions
Date: Wed, 28 Aug 2024 17:39:17 +0000
Message-ID: <169143.c2315920557@nixpkgs.nixlore.dev>
In-Reply-To: <169143@nixpkgs.nixlore.dev>
References: <169143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169143#issuecomment-2315920557
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this be closed as uwsm is now merged?

No. This is still an issue within the standard NixOS set where UWSM implementation is not the default. 
Until a viable solution is found this issue should remain open.


> It doesn't apply to all sessions out of the box, the way you have to set up every session feels quite un-nix. But that can be improved.

Indeed, it can be used to wrap Wayland sessions out of the box by default without further configuration. Implementing that would require community feedback and feedback from DM maintainers, and of course wider testing. 

The current implementation should suffice for standard use/testing until the software matures.

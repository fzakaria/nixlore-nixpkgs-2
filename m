From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: fix mishandling of empty package list
Date: Thu, 21 Apr 2022 19:31:58 +0000
Message-ID: <169316.c1105673387@nixpkgs.nixlore.dev>
In-Reply-To: <169316@nixpkgs.nixlore.dev>
References: <169316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169316#issuecomment-1105673387
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, now I see. There is another substitution block below which handles the MacOS part.

https://github.com/NixOS/nixpkgs/blob/187764481b2bb6ce7ee825b497d4c91095622a17/pkgs/build-support/emacs/wrapper.nix#L216-L232

I can add the missing line, but I cannot test this and not the autoloads on Mac. I can empty out the autoloads or include them, what do you think ?

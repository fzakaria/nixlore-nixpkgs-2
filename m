From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: fix mishandling of empty package list
Date: Thu, 21 Apr 2022 19:57:14 +0000
Message-ID: <169316.c1105696507@nixpkgs.nixlore.dev>
In-Reply-To: <169316@nixpkgs.nixlore.dev>
References: <169316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169316#issuecomment-1105696507
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I can empty out the autoloads or include them, what do you think ?

I think it should be included to make launching from the CLI and desktop consistent.

I also noticed that `@wrapperSiteLispNative@` too isn't properly substituted in the macOS wrapper. Maybe there should be a comment in the following location to remind people to keep the two wrappers in sync.

https://github.com/NixOS/nixpkgs/blob/187764481b2bb6ce7ee825b497d4c91095622a17/pkgs/build-support/emacs/wrapper.nix#L207

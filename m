From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Sun, 23 Jul 2023 23:48:32 +0000
Message-ID: <244737.c1646993110@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1646993110
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not asking you to switch your systems to journald. 

@ElvishJerricco Sorry, I misinterpreted you. I thought you were suggesting me to switch to journald.

> That matters a lot and right now it's very hard to help with how little info we have, including the fact that you haven't shared almost any of your configuration.

The NixOS configuration for this system (my laptop) is 3.5K lines of code (excluding blank lines and comments), plus I have about 200 patches applied to `nixpkgs`, so I'm not sure sharing all of that information would necessarily be productive nor would I like to do that, for privacy reasons.

If you'd like me to provide some specific details or at least narrow it down to a few specific options or even an option tree, or run any commands, or change anything, I could try to do that instead.

Or if you could provide a comment similar to the one you provided in https://github.com/NixOS/nixpkgs/issues/245089#issuecomment-1646966283 then I can try looking into those details to see if I can debug the issue myself, or at least see if I can get more relevant information. As an example, right now I am in the process of trying to extract my initrd and look into the configuration of the units you mentioned in that issue to see if anything looks suspicious.

In any case, if you don't want or you don't think you can help me this way, that's also perfectly fine! You have no obligation to help debug my issues, some of which may be unique to my configuration. 

In any case, I really appreciate and am very grateful for all the help you've provided so far! Thank you.

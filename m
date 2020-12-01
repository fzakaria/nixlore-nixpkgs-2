From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 0.9.5-2 -> 0.9.6
Date: Tue, 01 Dec 2020 17:18:47 +0000
Message-ID: <105589.c736696410@nixpkgs.nixlore.dev>
In-Reply-To: <105589@nixpkgs.nixlore.dev>
References: <105589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105589#issuecomment-736696410
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Works fine now that it's on Electron 11.
> > Some minor things with xdg interop but I don't think that's a blocker at the moment:
> > ```
> > /run/current-system/sw/bin/xdg-open: line 883: x-www-browser: command not found
> > ```
> 
> Can you do a separate PR with that?

Just tried it again and it opened the `settings.json` in Firefox so it might be fine.
Here is a [similar situation](https://bugzilla.redhat.com/show_bug.cgi?id=755553#c9) and details on why it might happen.

I'm currently using xmonad+none and have most of these settings unset, so I will probably see this type of "error" more than others, but I don't think it requires any further action, unless I'm misunderstanding anything.

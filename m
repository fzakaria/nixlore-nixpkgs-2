From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` crashes/quits DE/WM
Date: Sun, 28 Nov 2021 09:27:13 +0000
Message-ID: <146727.c981052391@nixpkgs.nixlore.dev>
In-Reply-To: <146727@nixpkgs.nixlore.dev>
References: <146727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146727#issuecomment-981052391
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW
i experienced this issue on 2021-11-03 (on sway) and didn't report it

i assumed it was a one-off (something i think may not be worth avoiding on nixos-unstable)
an incorrect conclusion that was re-enforced by me only getting a third occurrence on sway yesterday

even though the issue did occur on every new `switch` on my laptop running i3 (which i only use occasionally (probably spanning changes that trigger this issue)),
i assumed that was an adequately different system that the issue wasn't related
and X based stuff is common enough that i thought someone would be on it

i'm definitely going to be more likely to report this kind of stuff in the future
especially when we're approaching a release branch-off

though lack of know-how on collecting data about such a crash definitely held me back from filling in the bug report issue template as well
("it crashed" doesn't feel like an actionable report to me, especially in this case as running `switch` immediately after, doesn't cause the issue again)

i felt obliged to investigate before reporting, but since i had no idea what could have caused it, didn't want to spend a lot of time on this, and assumed someone more familiar with the matter would catch it

From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Includes the necessary patches for the build in the 5.10 kernel
Date: Sun, 10 Jan 2021 23:04:02 +0000
Message-ID: <108285.c757559884@nixpkgs.nixlore.dev>
In-Reply-To: <108285@nixpkgs.nixlore.dev>
References: <108285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108285#issuecomment-757559884
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Guys just to update, I included the relevant patches from svn referecing this issue (the 3 that @blitz linked here) I and did get a bunch of compile errors, this week has been a little to busy so I did not have enough time to debug yet , so sorry for that.

No worries. The easiest option would be to wait until the VBox people make a new release that includes these fixes. That would spare us the pain of backporting. They had a "once-per-month" cadence, but only until October. Not sure what's happening on their end that prevents a new release. I would guess though that NixOS is not the only customer poking them about 5.10.

If having a potentially slightly b0rken VirtualBox on Linux 5.10 is better than no VirtualBox at all, I'd be in favor of only using the partial backport from the original bug report.

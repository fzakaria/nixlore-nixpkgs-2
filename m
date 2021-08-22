From: "treed" <treed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: barman cron tries to run barman wrapper script with python
Date: Sun, 22 Aug 2021 19:21:41 +0000
Message-ID: <135238.c903317863@nixpkgs.nixlore.dev>
In-Reply-To: <135238@nixpkgs.nixlore.dev>
References: <135238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135238#issuecomment-903317863
X-GitHub-Login: treed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I figured the fix would involve something like that. Sounds reasonable to me.

> On Aug 22, 2021, at 08:05, freezeboy ***@***.***> wrote:
> 
> ﻿
> As this "feature" is intended to use the correct python executable (and nix already handles this properly), i propose to patch de file command_wrapper.py:1012 and remove the sys.executable from the command line.
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android.

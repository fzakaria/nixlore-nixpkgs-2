From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 05 Oct 2024 15:23:56 +0000
Message-ID: <216245.c2395091779@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2395091779
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question.. did you by any chance update opencv? It did receive an update recently. Wondering if that may have fixed the bug 🤔

No, I have opencv 4.9.0 (from nixpkgs) and I think you're referring to 4.10.0

I actually had the issue a second time when I went to see the opencv version on my laptop... :s 
For now, I'd say I had it like 10% of the times I suspended my laptop, not ideal but usable.

Once it happened, every time howdy is ran the bug occurs until the next reboot. As if it was stuck in a special state. And since the program is not running in between calls, maybe some data files from howdy are being corrupted ? Or maybe it's a "the camera is already in use" bug or something.

I'm waiting for the bug to appear to investigate more.

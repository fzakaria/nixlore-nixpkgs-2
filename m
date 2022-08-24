From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: refactor version generation
Date: Wed, 24 Aug 2022 14:03:47 +0000
Message-ID: <179372.c1225772340@nixpkgs.nixlore.dev>
In-Reply-To: <179372@nixpkgs.nixlore.dev>
References: <179372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179372#issuecomment-1225772340
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh hello! I didn't intentionally close this but was instead pruning branches in my nixpkgs fork. But I am sort of glad that it got your attention. :P

> My apologies, it appears I missed this before. This definitely looks interesting, id be interested in trying to get something similar merged that doesn't use `lib.importJson`. That uses IFD, which is prohibited in nixpkgs.

I see. That's interesting because I was borrowing the idea from `chromium` [here](https://github.com/NixOS/nixpkgs/blob/f7124f257e586ee12106c61cc6d3bc6a220948b9/pkgs/applications/networking/browsers/chromium/default.nix#L23) which uses `lib.importJson`.

> If you're still interested in this, all that would need to happen is for the python script to produce nix code instead of json.

Yes, I am busy at the moment but am willing to figure this out later this week or so. I will open another PR mentioning this one when it's done. :D

From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Sun, 16 Jul 2023 22:17:33 +0000
Message-ID: <243071.c1637203206@nixpkgs.nixlore.dev>
In-Reply-To: <243071@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#issuecomment-1637203206
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the Atik driver (atik_ccd) is also not finding the camera although they show up correctly with lsusb.

This turned out to be a simple permission error. When running as root I can control the Atik CCD flawlessly. Haven't figured out which group I need to add myself to but it was not a fault of the driver, which works flawlessly.

> I added some fixup commits (e.g. for autoPatchelfHook) on top of your branch, which you may use and incorporate into your changes: https://github.com/panicgh/nixpkgs/tree/indi-pr-243071-suggestions

Thank you very much @panicgh . Have added all your suggestions, much better now :)

> Maybe you can also cleanup the commit message in [c822319](https://github.com/NixOS/nixpkgs/pull/243071/commits/c82231910d2f98b4786383099d9a5b6d70788db5)

Done

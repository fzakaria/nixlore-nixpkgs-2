From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Sat, 15 Jul 2023 13:45:53 +0000
Message-ID: <243071.r1531385042@nixpkgs.nixlore.dev>
In-Reply-To: <243071@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#pullrequestreview-1531385042
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I added some fixup commits (e.g. for autoPatchelfHook) on top of your branch, which you may use and incorporate into your changes: https://github.com/panicgh/nixpkgs/tree/indi-pr-243071-suggestions

It passes nixpkgs-review for me on linux-x86_64 and diffoscope does not indicate changes compared to your original branch besides pentax_settings.json path.

Maybe you can also cleanup the commit message in [c822319](https://github.com/NixOS/nixpkgs/pull/243071/commits/c82231910d2f98b4786383099d9a5b6d70788db5), because it appears to be just the result of squashing some standalone commits. Not everything there may still make sense or may be needed.

From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diffoscope: building suggests to adding "tools" to allowUnfreePredicate
Date: Sun, 21 May 2023 19:28:25 +0000
Message-ID: <233278.c1556268521@nixpkgs.nixlore.dev>
In-Reply-To: <233278@nixpkgs.nixlore.dev>
References: <233278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233278#issuecomment-1556268521
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor there are different answers on different levels:

- `tools` is the name of that package in the Android SDK, however, I can change the derivation's name to something like `androidenv-tools`, and if it doesn't break anything I'll create the PR, but first you need to confirm this is what you are asking here.

- as far as I remember, androidenv required `allowUnfree` before I applied any changes, so I don't understand why you found my commit!

- I have no clue what's  `allowUnfreePredicate`!

If none of the above answers are useful, please explain more.

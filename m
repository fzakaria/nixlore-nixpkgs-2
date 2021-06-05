From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sat, 05 Jun 2021 05:03:39 +0000
Message-ID: <125600.c855184478@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-855184478
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the kernel config... I guess we really can do it like your PR, and always build our kernels with the options enabled.

We'd need to look more into the issues those options can cause, if any. Though supposedly Ubuntu has it enabled by default if I understand things right?

* * *

**EDIT** Looking at the description, I see no reasons not to turn them on. They are, after all, in the mainline kernel, so they must be good enough to be there not in the staging-directory-of-shame. I guess the main reason it's not turned on is because it's not turned on by default, since defaults are conservative and these are boolean options, not modules.

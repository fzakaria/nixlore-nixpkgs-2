From: "tmnvanderberg" <tmnvanderberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: selector 'glibc-locales' matches no derivations
Date: Sat, 30 Jul 2022 19:40:04 +0000
Message-ID: <183960.c1200282998@nixpkgs.nixlore.dev>
In-Reply-To: <183960@nixpkgs.nixlore.dev>
References: <183960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183960#issuecomment-1200282998
X-GitHub-Login: tmnvanderberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for your answer.

I don't particularly want to use en_AT, I'm not sure why it is being set. Even when I set LC_TIME to "en_US.UTF-8" in extraLocaleSettings it seems to be set to en_AT. 

You're also right about en_US without UTF-8, that was just me trying to cargo-cult my way out of this.

But without this (or for that matter, no locale settings in my config) I still get the `selector 'glibc-locales' matches no derivations`.

From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hunspell dictionaries require per-user installation.
Date: Mon, 17 Aug 2020 20:41:18 +0000
Message-ID: <95455.c675103318@nixpkgs.nixlore.dev>
In-Reply-To: <95455@nixpkgs.nixlore.dev>
References: <95455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95455#issuecomment-675103318
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann , on stable it was broken; the output was above though I only have the `hunspellDicts.en-us-large` dictionary and `hunspell`.

I usually run unstable myself (or edge, often plus my own overlay), but this is a machine I manage for someone else and intend to put on auto-update, so I'm not sure it's worth switching to unstable.

Admittedly, I was unable to check how out-of-date the 20.03 stable channel was relative to unstable; my main NixOS box has been out of commission for a while due to LTUAE...and the libreoffice spellcheck is the more important part, anyway (but seems to have other things preventing it from working).

I'll try to get my NixOS dev box up and confirm that this works on unstable by next Monday (and whether or not stable has been fixed), and perhaps attempt to identify what caused the breakage if it is still broken.

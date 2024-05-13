From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add widevine support on aarch64
Date: Mon, 13 May 2024 00:22:26 +0000
Message-ID: <251085.c2106429794@nixpkgs.nixlore.dev>
In-Reply-To: <251085@nixpkgs.nixlore.dev>
References: <251085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251085#issuecomment-2106429794
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We managed to get rid of the whole logic `widevineCdm` derivation in favor of the roughly two years old `widevine-cdm` package that is also used by `qutebrowser` and `vivaldi` in #311202.

This should, at least theoretically, allow us to concentrate the /Widevine on `aarch64-linux` efforts/ on a single derivation (`widevine-cdm`) instead of multiple mostly redundant implementations.

I am sorry that this PR has been left unreviewed for so long.
I've since been added as one of the two `{ungoogled-,}chromium` maintainers and did some Widevine related work in #310209.

While I don't actually use `chromium` with Widevine (or `chromium` at all, really), I would certainly like to help and eventually merge something like this.

At least assuming you didn't lose interest in it, which, well, I could totally understand if you did.
But I hope I can provide a better experience from now on.

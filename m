From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: 8.2.1719 -> 8.2.3455
Date: Tue, 15 Feb 2022 07:05:45 +0000
Message-ID: <159735.c1039926494@nixpkgs.nixlore.dev>
In-Reply-To: <159735@nixpkgs.nixlore.dev>
References: <159735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159735#issuecomment-1039926494
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case, reading the diff on the patchfile is difficult because of the double-diff, but it looks like you didn't really change much besides adding `-DMACOS_X_DARWIN`?

If a sanity check of the various embedded languages works (I generally just did a "hello world" print in each language) then that's probably good enough.

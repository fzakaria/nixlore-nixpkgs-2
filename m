From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: existing `/etc/sub*id` incorrectly updated by `nixos-rebuild switch` when `users.users.*.subUidRanges` and `users.users.*.subGidRanges` are explicitly set
Date: Mon, 04 Sep 2023 05:17:38 +0000
Message-ID: <155581.c1704625665@nixpkgs.nixlore.dev>
In-Reply-To: <155581@nixpkgs.nixlore.dev>
References: <155581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155581#issuecomment-1704625665
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to make sure this wasn't happening on my system but I couldn't reproduce it.

I tried the following:
* Add `users.users.*.sub*idRanges` for a couple existing users and verify the `/etc/sub*id` files are created correctly.
* Change the range for one of those users and verify the files were updated correctly.
* Add `sub*idRanges` to an additional user and verify the files were updated correctly.
* Remove the ranges from the additional user and verify the files were updated correctly.

Maybe I'm not understanding where the "pre-existing" `/etc/sub*id` files came from in this report. But maybe it's been fixed?

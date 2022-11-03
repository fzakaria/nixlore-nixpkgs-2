From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mastodon default settings not sensibly usable, mastodon not a login user
Date: Thu, 03 Nov 2022 09:43:40 +0000
Message-ID: <199029.c1301851277@nixpkgs.nixlore.dev>
In-Reply-To: <199029@nixpkgs.nixlore.dev>
References: <199029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199029#issuecomment-1301851277
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the mastodon docs, it is described the following way:

> first we must create the user Mastodon will be running as:

> `adduser --disabled-login mastodon`

> We can then switch to the user:

> `su - mastodon`

https://docs.joinmastodon.org/admin/install/

But `su - mastodon` is not possible, it gives the error `This account is currently not available.` They do recommend `--disabled-login` (which is what I meant by it shouldn't be a login user), but still they seem to do something different than nixos does.

> My way for doing that is just running sudo -su mastodon and continuing in that shell.

Maybe that's fine, and it would be helpful to document this somewhere, so people don't spend a long time trying to find it out.

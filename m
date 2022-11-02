From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mastodon default settings not sensibly usable, mastodon not a login user
Date: Wed, 02 Nov 2022 11:48:57 +0000
Message-ID: <199029.c1300195085@nixpkgs.nixlore.dev>
In-Reply-To: <199029@nixpkgs.nixlore.dev>
References: <199029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199029#issuecomment-1300195085
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think upstream intends `tootctl` only to be run by the mastodon user. My way for doing that is just running `sudo -su mastodon` and continuing in that shell. The reason why `sudo -u mastodon mastodon-env tootctl foo` doesn't work is probably because sudo inherits PATH from the user you are coming from?

I'm not sure I understand the concept of a login user enough. How would mastodon become a login user and why would that be a bad idea?

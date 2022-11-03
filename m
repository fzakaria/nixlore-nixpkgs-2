From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mastodon default settings not sensibly usable, mastodon not a login user
Date: Thu, 03 Nov 2022 11:37:16 +0000
Message-ID: <199029.c1301973270@nixpkgs.nixlore.dev>
In-Reply-To: <199029@nixpkgs.nixlore.dev>
References: <199029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199029#issuecomment-1301973270
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Other services like nextcloud include a wrapper that sudos to the right user. This should be added for mastodon, too.

Sounds like a good solution. Then we could make the `mastodon_env` command globally available.

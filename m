From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: switch the default to 3.44
Date: Wed, 29 Jul 2020 18:22:30 +0000
Message-ID: <94184.c665825403@nixpkgs.nixlore.dev>
In-Reply-To: <94184@nixpkgs.nixlore.dev>
References: <94184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94184#issuecomment-665825403
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issues is probably be that we're not passing `--enable-libpkix`, bitwarden with an nss built with it syncs whereas without it doesn't.

Edit: discord as well.

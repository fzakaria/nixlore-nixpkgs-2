From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: can't change cache and log directories
Date: Wed, 26 Aug 2020 22:05:47 +0000
Message-ID: <96191.c681148118@nixpkgs.nixlore.dev>
In-Reply-To: <96191@nixpkgs.nixlore.dev>
References: <96191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96191#issuecomment-681148118
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't all that these flags in the derivation about configuring default paths, that are used when nginx is configured without these parameters?

I think it's sane to have `nginx` default to behaviour as a system daemon, which we currently do.

If people want to use `nginx` outside of the module system, can't they just set these values to their value, either by providing a `nginx.conf`, or by setting things with `-g`?

From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless is not able to access redis
Date: Fri, 22 Jul 2022 16:23:57 +0000
Message-ID: <179432.c1192740626@nixpkgs.nixlore.dev>
In-Reply-To: <179432@nixpkgs.nixlore.dev>
References: <179432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179432#issuecomment-1192740626
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So from the discourse thread:

The fix is to _not_ configure redis for paperless. This way, paperless spins up a redis instance for its own. I don't know whether this comes from the nixos service definition or from paperless itself and I don't care. It is not documented anywhere and this sucks.

At least it is documented here in this issue now.

Gonna close this now.

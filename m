From: "adrianmgg" <adrianmgg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Windscribe
Date: Sun, 23 Jun 2024 00:32:04 +0000
Message-ID: <158368.c2184269070@nixpkgs.nixlore.dev>
In-Reply-To: <158368@nixpkgs.nixlore.dev>
References: <158368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158368#issuecomment-2184269070
X-GitHub-Login: adrianmgg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the helper service ... is trying to access some scripts it expects to be in /etc/windscribe and /opt/windscribe.
> 
> If we could patch those paths in Windscribe then that would be ideal. Worst case scenario — wrap it in a FHS environment that gaslights Windscribe into thinking that those paths exist, but that should be the last resort
>
> &mdash; https://github.com/NixOS/nixpkgs/issues/158368#issuecomment-2167479192

i'll work on patching these, ~~looks like it shouldn't be too hard~~.

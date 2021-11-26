From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Disable bash tracing
Date: Fri, 26 Nov 2021 13:18:04 +0000
Message-ID: <147498.c979972376@nixpkgs.nixlore.dev>
In-Reply-To: <147498@nixpkgs.nixlore.dev>
References: <147498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147498#issuecomment-979972376
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I'm not too keen on disabling this. When it was introduced there was quite some discussion about it (see [here](https://github.com/NixOS/nixpkgs/pull/106857#discussion_r588920257) for some of that). The main reason it is there is that ACME failures tend to be really hard to reproduce, and having the script's logs has always been really helpful in debugging.

With the module working reliably for quite some time now, I can understand that the value of having it enabled is probably being outweighed by the log spam. I'm still undecided though, I'd be keen to hear what other people think (@NixOS/acme & co).

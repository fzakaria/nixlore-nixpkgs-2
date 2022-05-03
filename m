From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prosody: 0.11.13 -> 0.12.0
Date: Tue, 03 May 2022 09:03:56 +0000
Message-ID: <169802.c1115880607@nixpkgs.nixlore.dev>
In-Reply-To: <169802@nixpkgs.nixlore.dev>
References: <169802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169802#issuecomment-1115880607
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's been quite a journey...

I know the feeling so I merge as is. I've noticed that prosody has some busted tests. It would be nice if we could enable these in the future. I want to experiment with luarocks "flat" installs (i.e., dont install in a subdirectory lib/lua5.2 but at the root of the derivation directly) and to minimize breakage/help with dev, I try to enable tests on several packages. 
This may also prevent breakage when updating the luarocks package set. Feel free to ask me should you have any question on the matter.

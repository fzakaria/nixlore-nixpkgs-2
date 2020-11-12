From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libX11: fix static build
Date: Thu, 12 Nov 2020 01:01:30 +0000
Message-ID: <103278.c725753199@nixpkgs.nixlore.dev>
In-Reply-To: <103278@nixpkgs.nixlore.dev>
References: <103278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103278#issuecomment-725753199
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output of this derivation is correct, I think it would be quite weird to link libxcb in with libX11, likewise it would be pretty hacky to trick consumers of libX11 to link with libxcb using NIX_LDFLAGS or whatever. sadly I think that this is just a bug in dbus which should be fixed. 

Knowing what other distros do would be good, I'll have a quick look.

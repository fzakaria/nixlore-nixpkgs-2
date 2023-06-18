From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blueprint-compiler: 0.6.0 -> 0.8.1
Date: Sun, 18 Jun 2023 12:10:27 +0000
Message-ID: <238303.c1596123374@nixpkgs.nixlore.dev>
In-Reply-To: <238303@nixpkgs.nixlore.dev>
References: <238303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238303#issuecomment-1596123374
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @BenediktBroich it seems like "giara" expects version 0.6 of blueprint-compiler, I even tried bumping the version of giara to 1.1.0 but it still relies on version 0.6 of blueprint-compiler.
So I guess we have to ask upstream for 0.8 support.
As I unfortunately don't have much spare time at the moment, and I no longer use giara, maybe we should consider dropping giara from nixpkgs so you can carry on with the update of blueprint-compiler.

EDIT: it seems like the change is non-trivial and I got giara to work with blueprint 0.8. So I opened PR https://github.com/NixOS/nixpkgs/pull/238409 which works with both version 0.6 and 0.8. So after that is merged there should no longer be a blocker for your PR. Thanks.

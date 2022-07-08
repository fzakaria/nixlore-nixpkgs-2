From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Fri, 08 Jul 2022 07:07:44 +0000
Message-ID: <176819.c1178634037@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1178634037
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very cool, although having every module does make it a bit bulky.

It would be a bit more maintenance overhead buy what do you think about adding some configuration arguments.

E.g.


enableXModule ? true
enableYModule ? false

And then a bunch of lib.optionals

Im not sure what the default modules should be

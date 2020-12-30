From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2020.12.1 -> 2020.12.2
Date: Wed, 30 Dec 2020 16:15:36 +0000
Message-ID: <107975.c752677111@nixpkgs.nixlore.dev>
In-Reply-To: <107975@nixpkgs.nixlore.dev>
References: <107975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107975#issuecomment-752677111
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `denonavr` doesn't build with Python 3.9 but builds with older Pythons. Looks like an upstream issue, should we report it and disable the build of `denonavr` on Python 3.9 thinking ?

Thanks, reported in https://github.com/scarface-4711/denonavr/issues/179.

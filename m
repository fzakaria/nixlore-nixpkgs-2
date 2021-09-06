From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam startup fails on missing `libpipewire-0.3.so.0` library
Date: Mon, 06 Sep 2021 23:50:27 +0000
Message-ID: <124308.c913901178@nixpkgs.nixlore.dev>
In-Reply-To: <124308@nixpkgs.nixlore.dev>
References: <124308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124308#issuecomment-913901178
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@owen-d 

Do you have a stale `steam` installed under your user account, or otherwise have a stale `steam` in your path somewhere?

Try a `which steam` to see where `steam` is coming from.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-2 -> 7.1.0-4
Date: Mon, 26 Jul 2021 21:18:15 +0000
Message-ID: <130547.c887034069@nixpkgs.nixlore.dev>
In-Reply-To: <130547@nixpkgs.nixlore.dev>
References: <130547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130547#issuecomment-887034069
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke tests in perl532Packages.PerlMagick (staging-next) and perl530Packages.PerlMagick (staging-next-21.05). Probably should've been updated together.

Except there doesn't seem to be one?

https://hydra.nixos.org/build/148669227

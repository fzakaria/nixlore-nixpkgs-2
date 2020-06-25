From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Thu, 25 Jun 2020 08:42:37 +0000
Message-ID: <89453.c649381904@nixpkgs.nixlore.dev>
In-Reply-To: <89453@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#issuecomment-649381904
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK implementing `goDeps` / `vgo2nix` for `buildGoModule` would also resolve these problems and from the discussions in the other issues it seems like we're going to add it anyway.

I'm not sure if we should add an option that doesn't seem to work consistently for so few packages (5 of 7 out of ~230).

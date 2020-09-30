From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: mark broken on Darwin
Date: Wed, 30 Sep 2020 20:24:21 +0000
Message-ID: <99195.c701624801@nixpkgs.nixlore.dev>
In-Reply-To: <99195@nixpkgs.nixlore.dev>
References: <99195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99195#issuecomment-701624801
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually just built libhandy without gnome-desktop. I think the dependency there *might* be wrong. I don't expect you to add macos support (I will be removing gnome-desktop from libhandy now for GNOME 3.38), so maybe you can just add `platforms.unix` and mark it `broken = stdenv.isDarwin;`?

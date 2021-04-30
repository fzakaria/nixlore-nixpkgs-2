From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Fri, 30 Apr 2021 07:56:26 +0000
Message-ID: <119444.c829916111@nixpkgs.nixlore.dev>
In-Reply-To: <119444@nixpkgs.nixlore.dev>
References: <119444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444#issuecomment-829916111
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg is red because something does not eval correct. I don't really know why from ofborgs log. Maybe `nix-env -f . -qaP --show-trace` gives something more useful?

Yes, that helped. I decided to ditch minor versions (`gradle_x_y` is gone in favour of `gradle_x`) and expect it to eval now.

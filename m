From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 1.0.5 -> 1.1.0
Date: Sat, 25 Jul 2020 08:34:24 +0000
Message-ID: <90460.c663828859@nixpkgs.nixlore.dev>
In-Reply-To: <90460@nixpkgs.nixlore.dev>
References: <90460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90460#issuecomment-663828859
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's already got `aarch64_linux` down under platforms:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/deno/default.nix#L80

Does `aarch64` on android use a different double?
https://github.com/nixos/nixpkgs/blob/master/lib/systems/doubles.nix

Feel free to give it a try & let me know how it goes. Or maybe I'll be able to have a go in the next couple of days.

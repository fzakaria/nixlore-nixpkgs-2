From: "tboerger" <tboerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: init at 1.2.1
Date: Sun, 13 Nov 2022 20:48:01 +0000
Message-ID: <200599.c1312817933@nixpkgs.nixlore.dev>
In-Reply-To: <200599@nixpkgs.nixlore.dev>
References: <200599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200599#issuecomment-1312817933
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [The hedgedoc package](https://github.com/NixOS/nixpkgs/blob/d44a146cc1c6cf91547f4788610a1ded3c4e45d5/pkgs/servers/web-apps/hedgedoc/default.nix) also depends on `sqlite` and what they do is set up `buildPhase` to build the required native dependencies from source instead of fetching vendored ones. That could be a good start

I have seen that, but they are also copying the node_modules directory around. Is that really the way to go?

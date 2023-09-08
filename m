From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jq: 1.6 -> 1.7
Date: Fri, 08 Sep 2023 19:13:50 +0000
Message-ID: <246515.c1712116276@nixpkgs.nixlore.dev>
In-Reply-To: <246515@nixpkgs.nixlore.dev>
References: <246515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246515#issuecomment-1712116276
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests are passing for me (and for ofborg) on x86_64-linux, aarch64-linux and aarch64-darwin. Are you on x86_64-darwin?

Interesting... No x86_64-linux (i.e. NixOS)

> What revision did you apply this patch to?

Current nixos-unstable (0bffda19b8af722f8069d09d8b6a24594c80b352). Only other two commits [in my fork](https://github.com/miallo/nixpkgs/commits/my-master) are unrelated (they add two options to `nixos-rebuild`).

> As far as I can tell this is a locale problem, so Nix builds should not be affected. Are you building with the [sandbox](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-sandbox) enabled?

Nope, just a normal `nixos-rebuild switch`... 🤔

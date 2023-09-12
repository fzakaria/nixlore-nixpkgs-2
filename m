From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Tue, 12 Sep 2023 18:49:25 +0000
Message-ID: <254801.c1716248585@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#issuecomment-1716248585
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason we pulled it out is because these "impure" stdenvs are had to maintain and cannot be reasonably cached by `cache.nixos.org`

We've improved cross compiling to FreeBSD and NetBSD, and in https://github.com/NixOS/nix/pull/8887 I have added CI for cross compiling Nix itself. The next step is to create a bootstrap tools (which will at least initially be cross compiled) and boot from it natively, *purely*.

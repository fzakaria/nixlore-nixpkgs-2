From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Tue, 28 Jun 2022 18:09:42 +0000
Message-ID: <179467.c1169059095@nixpkgs.nixlore.dev>
In-Reply-To: <179467@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#issuecomment-1169059095
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not just use buildGoModule and then generate completions with something like [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/werf/default.nix#L54-L58)? I got a feeling that all that tarball juggling could be avoided.

It's a tarball that contains a binary.

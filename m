From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Tue, 24 May 2022 18:08:45 +0000
Message-ID: <173782.c1136277478@nixpkgs.nixlore.dev>
In-Reply-To: <173782@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#issuecomment-1136277478
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `nix shell .#blueprint-compiler` and then `blueprint-compiler compile file.blp`, it gives an error related to gobject-introspection. I don't understand why. This derivation works fine when used to build my gtk4 app in another derivation, but doesn't work when manually run in a shell

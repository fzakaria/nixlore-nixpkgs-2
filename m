From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.geary: disable failing edit_context_font test
Date: Fri, 02 Apr 2021 15:22:45 +0000
Message-ID: <118326.c812576443@nixpkgs.nixlore.dev>
In-Reply-To: <118326@nixpkgs.nixlore.dev>
References: <118326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118326#issuecomment-812576443
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eval error is `error: anonymous function at /home/lukegb/nixpkgs-geary/pkgs/applications/radio/ubertooth/default.nix:1:1 called without required argument 'pkgconfig', at /home/lukegb/nixpkgs-geary/lib/customisation.nix:69:16`, looks like 3e0713d5821bbb3c85a05401882ba8bb606b191b maybe broke it?

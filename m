From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pencil: crash startup sway/wayland
Date: Fri, 19 Aug 2022 08:21:34 +0000
Message-ID: <187298.c1220391338@nixpkgs.nixlore.dev>
In-Reply-To: <187298@nixpkgs.nixlore.dev>
References: <187298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187298#issuecomment-1220391338
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream bug: https://github.com/evolus/pencil/issues/724

Workaround: `nix-shell -p pencil --run 'pencil --disable-seccomp-filter-sandbox'`

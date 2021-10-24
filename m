From: "joachimschmidt557" <joachimschmidt557@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.22.11 -> 0.23.2
Date: Sun, 24 Oct 2021 19:27:31 +0000
Message-ID: <142755.c950380832@nixpkgs.nixlore.dev>
In-Reply-To: <142755@nixpkgs.nixlore.dev>
References: <142755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142755#issuecomment-950380832
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Philipp-M I think this is automatically added. When I do `nix show-derivation .#mpd` in my nixpkgs checkout with this PR in a branch, I see `-Dpipewire=enabled` in the meson flags.

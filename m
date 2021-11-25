From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` crashes/quits DE/WM
Date: Thu, 25 Nov 2021 13:20:41 +0000
Message-ID: <146727.c979209874@nixpkgs.nixlore.dev>
In-Reply-To: <146727@nixpkgs.nixlore.dev>
References: <146727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146727#issuecomment-979209874
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's two issues intertwined here. One is restarting too many graphical-related services (probably introduced by https://github.com/NixOS/nixpkgs/pull/141192), the other one was a too strict regex when detecting bootloaders (which was fixed with https://github.com/NixOS/nixpkgs/pull/140046).

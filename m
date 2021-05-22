From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 22 May 2021 13:40:23 +0000
Message-ID: <102547.c846410082@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-846410082
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most `pactl` uses are covered by `pw-cli` these days if you really want to avoid installing the pulseaudio package.

EDIT: and indeed installing the package does not start the pulse services so it does not interfere. You can also just open a shell with the package available if you only want to check something quickly: `nix-shell -p pulseaudio`

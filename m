From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: init at 2.1.36
Date: Sat, 12 Dec 2020 13:33:55 +0000
Message-ID: <106638.c743756907@nixpkgs.nixlore.dev>
In-Reply-To: <106638@nixpkgs.nixlore.dev>
References: <106638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106638#issuecomment-743756907
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be worth trying to run it in XWayland. `env -i ./result/bin/anki` should clear any env variable signaling QT to use Wayland natively and it'd fall back to X11.

Otherwise, `nixos-rebuild build-vm`ing your config with but with Xorg would probably be pretty simple and easy.

From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen sharing does not work on kde wayland + pipewire
Date: Tue, 09 Nov 2021 22:37:39 +0000
Message-ID: <145174.c964609692@nixpkgs.nixlore.dev>
In-Reply-To: <145174@nixpkgs.nixlore.dev>
References: <145174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145174#issuecomment-964609692
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the reason it's not making any effect is because it already includes pipewire in its buildDependencies.
https://github.com/NixOS/nixpkgs/blob/1fbe5a691270716797d72298d7da67ee2a9b1cac/pkgs/desktops/plasma-5/xdg-desktop-portal-kde.nix#L4

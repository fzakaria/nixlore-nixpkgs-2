From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita: 1.0.0.alpha.3 -> 1.0.0.alpha.4
Date: Wed, 22 Dec 2021 17:04:01 +0000
Message-ID: <151757.c999730633@nixpkgs.nixlore.dev>
In-Reply-To: <151757@nixpkgs.nixlore.dev>
References: <151757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151757#issuecomment-999730633
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently building `nix-shell -I nixpkgs=https://github.com/Cogitri/nixpkgs/archive/refs/heads/libadwaita.tar.gz -p authenticator --run authenticator`. But it overrides `gst-plugins-good-1.18.4` to pass non-existent meson flag: "gtk4-experiments" so it will probably be at least partially broken (I assume GStreamer is there for QR code scanning.)

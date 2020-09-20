From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-network-displays: init at 0.90.4
Date: Sun, 20 Sep 2020 17:39:33 +0000
Message-ID: <96951.c695814546@nixpkgs.nixlore.dev>
In-Reply-To: <96951@nixpkgs.nixlore.dev>
References: <96951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96951#issuecomment-695814546
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are actually trying to dissolve `gnome3` attribute set since it is inconvenient for libraries and feels weird for non-core apps. Would you mind moving the definition to `all-packages.nix`?

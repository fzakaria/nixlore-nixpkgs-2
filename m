From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: fix default plugin search paths
Date: Tue, 04 Jul 2023 18:44:18 +0000
Message-ID: <238268.c1620617189@nixpkgs.nixlore.dev>
In-Reply-To: <238268@nixpkgs.nixlore.dev>
References: <238268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238268#issuecomment-1620617189
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, Nix has a new/extra profile path now: `$XDG_STATE_HOME/nix/profile` or `$HOME/.local/state/nix/profile`. Ref. https://github.com/NixOS/nixpkgs/pull/241518

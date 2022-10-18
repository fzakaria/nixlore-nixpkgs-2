From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waynergy: init at 0.0.13
Date: Tue, 18 Oct 2022 09:43:05 +0000
Message-ID: <196478.r1145449814@nixpkgs.nixlore.dev>
In-Reply-To: <196478@nixpkgs.nixlore.dev>
References: <196478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196478#pullrequestreview-1145449814
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The desktop file installed under `share/applications/waynergy.desktop` containes a hardcoded path to `/usr/bin`. This will not work and should be replaced.

One way is like in https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/backup/vorta/default.nix#L39 but I'm not sure if there is better way.

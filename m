From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wine-wayland: added derivation for building the experimental Wayland driver for Wine
Date: Fri, 14 Jan 2022 15:23:27 +0000
Message-ID: <153932.r853009846@nixpkgs.nixlore.dev>
In-Reply-To: <153932@nixpkgs.nixlore.dev>
References: <153932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153932#pullrequestreview-853009846
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice work. I think however if you move the overrides from `wayland.nix` into `base.nix` your patch will be much cleaner and a lot more future proof. 

I imagine wayland support will make it into other variants some day, so we probably just want a new entry in  `supportFlags` for it.

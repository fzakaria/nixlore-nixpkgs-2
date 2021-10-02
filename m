From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: init at 0.95a-RC15
Date: Sat, 02 Oct 2021 09:44:04 +0000
Message-ID: <140064.c932723645@nixpkgs.nixlore.dev>
In-Reply-To: <140064@nixpkgs.nixlore.dev>
References: <140064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140064#issuecomment-932723645
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> anonymous function at /nix/store/jzq03pnw1y5a0vgcrsjbhdrxsmqgxmqj-source/pkgs/games/starsector/default.nix:1:1 called without required argument 'alsaLib', at /nix/store/jzq03pnw1y5a0vgcrsjbhdrxsmqgxmqj-source/lib/customisation.nix:69:16

Usage of aliases is not allowed, simply change all `alsaLib` to `alsa-lib`.

https://github.com/NixOS/nixpkgs/blob/40c61e528f0c7f503e73666ee60ab064b8a0944b/pkgs/top-level/aliases.nix#L46

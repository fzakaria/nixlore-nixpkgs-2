From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celluloid: 0.21 -> 0.22
Date: Tue, 04 Jan 2022 10:56:12 +0000
Message-ID: <153462.c1004709821@nixpkgs.nixlore.dev>
In-Reply-To: <153462@nixpkgs.nixlore.dev>
References: <153462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153462#issuecomment-1004709821
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we use `wrapGAppsHook4`? We can do `substituteInPlace meson-post-install.py --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"` (update: upstream has applied the change: https://github.com/celluloid-player/celluloid/commit/bbb4d4f06a5a0e4b9a43b9af2e94b5fa0801d395).

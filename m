From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Mon, 18 Dec 2023 15:06:36 +0000
Message-ID: <245005.c1860752691@nixpkgs.nixlore.dev>
In-Reply-To: <245005@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#issuecomment-1860752691
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if the service would also set a symlink for `~/.config/openxr/1/active_runtime.json` from `share/openxr/1/openxr_monado.json`. Correct me if I am wrong, but I feel like the setupHook should help with this, but for some reason, if I have the monado pkg in `environment.systemPackages`, openxr_runtime_list can't find the runtime file.

From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate existing usages of fixup_yarn_lock with fixup-yarn-lock from prefetch-yarn-deps
Date: Wed, 22 Nov 2023 22:35:17 +0000
Message-ID: <240174.c1823589928@nixpkgs.nixlore.dev>
In-Reply-To: <240174@nixpkgs.nixlore.dev>
References: <240174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240174#issuecomment-1823589928
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight what about the following files? they use the `fixup_yarn_lock`  as well:

- `pkgs/applications/networking/cluster/tilt/assets.nix`
- `pkgs/applications/networking/instant-messengers/hydrogen-web/unwrapped.nix`
- `pkgs/development/python-modules/dash/default.nix`
- `pkgs/development/tools/electron/common.nix`
- `pkgs/development/tools/redisinsight/default.nix`
- `pkgs/servers/gotify/ui.nix`
- `pkgs/servers/monitoring/grafana-agent/default.nix`

should these be added at the top?

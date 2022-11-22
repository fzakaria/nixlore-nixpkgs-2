From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mastodon module doesn't support `WEB_DOMAIN`
Date: Tue, 22 Nov 2022 19:33:37 +0000
Message-ID: <202399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202399
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.joinmastodon.org/admin/config/#web_domain

Will require passing this option to [`env`](https://github.com/NixOS/nixpkgs/blob/17933082cc2c62fb64131764fd38af7577b3a1a2/nixos/modules/services/web-apps/mastodon.nix#L8) and setting up the proxy in [`virtualHosts`](https://github.com/NixOS/nixpkgs/blob/17933082cc2c62fb64131764fd38af7577b3a1a2/nixos/modules/services/web-apps/mastodon.nix#L640).

I plan to open a PR for this at some point, but a workaround is here: https://git.gibbr.org/ryan/nixos/src/branch/master/modules/services/mastodon.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202399

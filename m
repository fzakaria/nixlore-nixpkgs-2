From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jellyfin: add dataDir option
Date: Tue, 12 Oct 2021 14:08:30 +0000
Message-ID: <141367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141367
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently run Jellyfin in a Docker container but want to deploy it using an ephemeral NixOS container. However, `services.jellyfin` does not expose a `dataDir` option and runs Jellyfin with `--datadir '/var/lib/${StateDirectory}'` where `serviceConfig.StateDirectory = "jellyfin"`. I understand that this directory will be cleared when the container restarts.

I'm not familiar with `systemd`'s `StateDirectory` nor the aggressive sandboxing. Need I consider something else when adding the `dataDir` option other than user permissions?

@minijackson

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141367

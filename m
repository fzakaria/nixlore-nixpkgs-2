From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-containers: bind container units to machined and dbus
Date: Tue, 27 Apr 2021 16:18:10 +0000
Message-ID: <120636.c827736212@nixpkgs.nixlore.dev>
In-Reply-To: <120636@nixpkgs.nixlore.dev>
References: <120636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120636#issuecomment-827736212
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looked at this a bit more due to "shutdown during startup: issues: when a container is stopped before it has reached the in-container systemd it won't shut down properly. setting `--kill-signal=SIGRTMIN+3` on nspawn should be sufficient to solve both that and what we tried to solve here, maybe without needing a stop command on the container unit at all. will have to test this some more.

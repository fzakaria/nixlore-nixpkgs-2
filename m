From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Thu, 18 Feb 2021 22:38:38 +0000
Message-ID: <110615.c781682081@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-781682081
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/etc/pipewire/pipewire.conf` is not supposed to exist, since the `PIPEWIRE_CONFIG_FILE` env variable (defined for the systemd user service) points somewhere else. Do you see something weird in `/nix/store/43884baaflihk674g4zddg1zhyxlam6a-pipewire.conf`? How are you setting up pipewire in your Nix configuration?

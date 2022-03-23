From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Wed, 23 Mar 2022 15:17:40 +0000
Message-ID: <165125.c1076481977@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1076481977
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, journalctl only shows my logs from 2021-12-01, so I have no idea. (I've also never run `systemctl enable <anything>` on NixOS with or without `--user`, lol.) Although, should it not be the case that the entirety of ~/.config/systemd/user should be handled by home-manager / NixOS (i.e. it itself should be a symlink to a store path)?

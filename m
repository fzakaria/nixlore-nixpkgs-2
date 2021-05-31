From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/services/torrent/transmission.nix:_add_th?= =?utf-8?q?e_web_UI_files_to_appa=E2=80=A6?=
Date: Mon, 31 May 2021 07:30:42 +0000
Message-ID: <124179.c851267981@nixpkgs.nixlore.dev>
In-Reply-To: <124179@nixpkgs.nixlore.dev>
References: <124179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124179#issuecomment-851267981
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nightmared , thanks I've indeed unintentionnaly dropped `r ${pkgs.transmission}/share/transmission/**` when moving the profile from NixOS to Nixpkgs. Maybe specifying `web/` is too much, though there is no other directory in `share/transmission/` for now. Otherwise LGTM.

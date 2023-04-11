From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnupg:_look_for_system_wide_config_files_at_/et?= =?utf-8?q?c/gnupg/*_rather_than_=E2=80=A6?=
Date: Tue, 11 Apr 2023 11:23:54 +0000
Message-ID: <218703.c1503152630@nixpkgs.nixlore.dev>
In-Reply-To: <218703@nixpkgs.nixlore.dev>
References: <218703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218703#issuecomment-1503152630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Global gpg configs, similar to ``~/.gnupg``. Before this, gnupg would look into the nix store where the config will be never.

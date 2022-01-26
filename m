From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Shell is slow to start
Date: Wed, 26 Jan 2022 14:38:17 +0000
Message-ID: <156830.c1022258435@nixpkgs.nixlore.dev>
In-Reply-To: <156830@nixpkgs.nixlore.dev>
References: <156830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156830#issuecomment-1022258435
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't find much of use in `systemd-analyze`, seems like `NetworkManager-wait-online` takes a whopping 7 seconds but it doesn't impact boot time or Gnome upon disable.

Furthermore, I tested SDDM instead of GDM and the same problem exists. The screen now stays black until Gnome Shell starts and prompts a password entry for keyring.

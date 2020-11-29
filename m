From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pipewire: 0.3.16 -> 0.3.17
Date: Sun, 29 Nov 2020 14:27:17 +0000
Message-ID: <105362.c735403021@nixpkgs.nixlore.dev>
In-Reply-To: <105362@nixpkgs.nixlore.dev>
References: <105362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105362#issuecomment-735403021
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably start using `/etc/pipewire/media-session.d/` for enabling the compat modules.

The nixos module now creates these files.  I think this is only effects the pipewire-media-session daemon, so we don't need to change anything else.

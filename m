From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME/Cinnamon/Pantheon: Clean up GSettings overrides and make strict
Date: Mon, 26 Sep 2022 07:14:10 +0000
Message-ID: <192969.c1257580377@nixpkgs.nixlore.dev>
In-Reply-To: <192969@nixpkgs.nixlore.dev>
References: <192969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192969#issuecomment-1257580377
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this reminds me to apply https://github.com/elementary/default-settings/pull/263 in #174279. For Pantheon some override like [this one](https://github.com/elementary/default-settings/blob/0b5923872f424404e2111098a52af627b9618fd5/overrides/default-settings.gschema.override.in#L125) is [ubuntu specific](https://git.launchpad.net/ubuntu/+source/gnome-settings-daemon/diff/debian/patches/ubuntu/media-keys-restore-terminal-keyboard-shortcut-schema.patch) and some patching will probably be needed to have strict enabled :disappointed:

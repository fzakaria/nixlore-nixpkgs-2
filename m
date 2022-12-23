From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cinnamon.nemo-with-extensions: init
Date: Fri, 23 Dec 2022 09:10:18 +0000
Message-ID: <206847.c1363761844@nixpkgs.nixlore.dev>
In-Reply-To: <206847@nixpkgs.nixlore.dev>
References: <206847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206847#issuecomment-1363761844
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Listing some "nice to have" stuff here, too lazy to do them for now though:

- [ ] (Not related to cinnamon) We probably want some "purer extensions interface" for `mate.python-caja` as well since folder-color-switcher **should** work on Caja.
- [ ] `PKG_CONFIG_LIBNEMO_EXTENSION_EXTENSIONDIR` is some dirty hack to me, we should fix them on upstream like https://github.com/Lafydev/wingpanel-indicator-ayatana/pull/30.
- [x] When we package more extensions from https://github.com/linuxmint/nemo-extensions/ we should probably not duplicate the same `version` and `src` over and over again, but some extensions do get specific tag like [`nemo-fileroller-5.6.1`](https://github.com/linuxmint/nemo-extensions/releases/tag/nemo-fileroller-5.6.1), we should take care of them as well.

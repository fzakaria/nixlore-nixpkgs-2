From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qq: 3.1.1-11223 -> 3.1.2-12912
Date: Wed, 17 May 2023 12:07:30 +0000
Message-ID: <232409.c1551275122@nixpkgs.nixlore.dev>
In-Reply-To: <232409@nixpkgs.nixlore.dev>
References: <232409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232409#issuecomment-1551275122
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking of using `libayatana-appindicator` in this package according to https://github.com/NixOS/nixpkgs/issues/96420. But if I simply replace `libappindicator` with `libayatana-appindicator`, QQ will fall back to legacy tray icon. Any ideas about this?

Update: Finally managed to make it work, inspired by https://github.com/microcai/gentoo-zh/commit/06ad5e702327adfe5604c276635ae8a373f7d29e

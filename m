From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Electron: Ozone/Wayland broken with wlroots 0.15
Date: Fri, 04 Feb 2022 22:59:47 +0000
Message-ID: <156352.c1030415194@nixpkgs.nixlore.dev>
In-Reply-To: <156352@nixpkgs.nixlore.dev>
References: <156352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156352#issuecomment-1030415194
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/electron/electron/releases/tag/v17.0.0 contains the necessary fixes for this issue.

However, Ozone/Wayland is still broken, unfortunately (should also affect wlroots 0.14, etc. but I didn't test that).

> Also: There's also another Electron regression to look out for: https://github.com/NixOS/nixpkgs/commit/e06082eda06ee586de17e0a060e8cd0eddd20c69 (hopefully it won't affect Electron 17 as well... :o - this time it's really a regression in Electron but it only seems to affect packages of Linux distribution so it might/should be fixable on our side)

@Synthetica9 if you can confirm that issue with wlroots 0.14 we could also close this issue in favor of https://github.com/NixOS/nixpkgs/issues/158175 as that seems to be the bigger issue (should affect any Wayland compositor).

From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutter: 0.98 -> 0.99
Date: Tue, 14 Sep 2021 04:55:54 +0000
Message-ID: <137739.r753471473@nixpkgs.nixlore.dev>
In-Reply-To: <137739@nixpkgs.nixlore.dev>
References: <137739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137739#pullrequestreview-753471473
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks fine.

> Added support for `gir1.2-ayatanaappindicator3`, because some distros don't have `gir1.2-appindicator3` anymore. If neither of **AppIndicator3** nor **AyatanaAppIndicator3** is available, on some DEs you will miss the tray icon, so it's recommended to have at least one of these 2 libraries installed.

I am not sure if we should add `libayatana-appindicator`, but we already have `libappindicator-gtk3` in `buildInputs` so I guess things should work (cannot test this on Pantheon currently, sorry).

Builds, basic functionality works (able to create screenshots), looks good.

https://user-images.githubusercontent.com/20080233/133197225-ceb07459-44e1-4bb3-a6d1-90fd69a1d24c.png

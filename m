From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] budgie.magpie: init at 0.9.2, replace Mutter with it on Budgie
Date: Thu, 17 Aug 2023 02:21:39 +0000
Message-ID: <249312.r1581644314@nixpkgs.nixlore.dev>
In-Reply-To: <249312@nixpkgs.nixlore.dev>
References: <249312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249312#pullrequestreview-1581644314
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw 2 other usage of mutter in `pkgs/desktops/budgie`:

- budgie-control-center: If the usage here is for schema keys and keyboard shortcuts I wonder if we can use magpie here as well.
- budgie-gsettings-overrides: I wonder if that can be just cleaned up, I don't aware of keys we override are from mutter/magpie

~~(To be clear I did not test any of my review comments :joy:)~~

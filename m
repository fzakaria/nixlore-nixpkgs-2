From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5ct should be a part of libsForQt5, like kvantum
Date: Sat, 21 Aug 2021 02:26:49 +0000
Message-ID: <131751.c903040024@nixpkgs.nixlore.dev>
In-Reply-To: <131751@nixpkgs.nixlore.dev>
References: <131751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131751#issuecomment-903040024
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have enough familiarity with the Qt infrastructure to fix this myself.

looks like all you need is to just move qt5ct from all-packages.nix to qt5-packages.nix, it will become libsForQt5.qt5ct

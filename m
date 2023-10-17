From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6ct and qt6Packages.qtstyleplugins-kvantum are not working together
Date: Tue, 17 Oct 2023 12:57:15 +0000
Message-ID: <239909.c1766366655@nixpkgs.nixlore.dev>
In-Reply-To: <239909@nixpkgs.nixlore.dev>
References: <239909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239909#issuecomment-1766366655
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this? https://github.com/NixOS/nixpkgs/blob/094681cd1e14261333f503bcbfacbb62362b686a/nixos/modules/config/qt.nix#L111-L116

It's very important that both Qt 5 and Qt 6 plugin paths are linked

From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/mtp: init
Date: Thu, 31 Mar 2022 20:17:45 +0000
Message-ID: <153470.c1085060239@nixpkgs.nixlore.dev>
In-Reply-To: <153470@nixpkgs.nixlore.dev>
References: <153470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153470#issuecomment-1085060239
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a patched QEMU just for this expression probably doesn't make sense, since it'll just break when Nixpkgs upgrades to QEMU 7.0. Instead, I've submitted https://github.com/NixOS/nixpkgs/pull/166711 which when merged, will allow this PR to be merged also.

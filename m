From: "matu3ba" <matu3ba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild offline
Date: Wed, 06 Apr 2022 10:37:44 +0000
Message-ID: <151548.c1090117146@nixpkgs.nixlore.dev>
In-Reply-To: <151548@nixpkgs.nixlore.dev>
References: <151548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151548#issuecomment-1090117146
X-GitHub-Login: matu3ba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approach for rebuild assumes that no new packages are installed.
alternatively, one can use `wpa_supplicant` flags to connect to wifi (or the ethernet pendant).
However that can be very tedious.

related issue of "running nixos-rebuild in a persistent session" https://github.com/NixOS/nixpkgs/issues/3702

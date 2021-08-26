From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] gnu-efi: 3.0.11 -> 3.0.13 bump broke systemd build
Date: Thu, 26 Aug 2021 09:33:49 +0000
Message-ID: <135758.c906248676@nixpkgs.nixlore.dev>
In-Reply-To: <135758@nixpkgs.nixlore.dev>
References: <135758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135758#issuecomment-906248676
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking upstream changes for posterity: at least some `gnu-efi` name collisions were fixed in https://github.com/systemd/systemd/commit/95ba433a5f34baf92921fb58051bc8241f908c0e (might be easier to backport).

From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring-daemon uses 100% CPU
Date: Tue, 22 Nov 2022 07:51:17 +0000
Message-ID: <202313.c1323248456@nixpkgs.nixlore.dev>
In-Reply-To: <202313@nixpkgs.nixlore.dev>
References: <202313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202313#issuecomment-1323248456
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> host os: `Linux 5.15.75-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20221120.690ffff`

690ffff does not contain https://github.com/NixOS/nixpkgs/pull/201229, can you upgrade your system to a more recent commit, or use the overlay in https://github.com/NixOS/nixpkgs/issues/201324#issuecomment-1315825676 and see if that resolves your problem?

/cc #202315

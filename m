From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 247.2 -> 247.3
Date: Wed, 03 Feb 2021 21:21:42 +0000
Message-ID: <111786.c772832531@nixpkgs.nixlore.dev>
In-Reply-To: <111786@nixpkgs.nixlore.dev>
References: <111786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111786#issuecomment-772832531
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! I reverted the workaround and successfully ran `nixosTests.networking.networkd.privacy`.

From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.vendor-reset: init at 0.0.18
Date: Sun, 29 Nov 2020 04:25:06 +0000
Message-ID: <105280.c735341268@nixpkgs.nixlore.dev>
In-Reply-To: <105280@nixpkgs.nixlore.dev>
References: <105280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105280#issuecomment-735341268
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR name (and commit description) should have "linuxPackages.vendor-reset" and not just "vendor-reset", I think, to make ofBorg do the right thing.

@ofborg build linuxPackages_4_14.vendor-reset linuxPackages_4_19.vendor-reset linuxPackages_4_4.vendor-reset linuxPackages_4_9.vendor-reset linuxPackages.vendor-reset linuxPackages_latest.vendor-reset

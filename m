From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrca: init at unstable-2023-07-08
Date: Fri, 10 Nov 2023 04:22:59 +0000
Message-ID: <242535.c1805065093@nixpkgs.nixlore.dev>
In-Reply-To: <242535@nixpkgs.nixlore.dev>
References: <242535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242535#issuecomment-1805065093
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest rev of qrca (`0f1edcada9e3b4c0eaae7952751ce2f3ca2567ac`) no longer builds with nixpkgs master since the version of extra-cmake-modules is too old (5.110.0 in nixpkgs, but 5.240.0 required)

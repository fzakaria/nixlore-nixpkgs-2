From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quake3-server: Init
Date: Tue, 16 Mar 2021 16:00:28 +0000
Message-ID: <111951.c800389436@nixpkgs.nixlore.dev>
In-Reply-To: <111951@nixpkgs.nixlore.dev>
References: <111951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111951#issuecomment-800389436
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it bad practice that `baseq3` is loaded from `/var` instead of store? `sha256` can still be verified at `preStart`, although it may take some time to calculate it at runtime.

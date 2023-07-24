From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Init unixODBCDrivers.msodbcsql17 darwin
Date: Mon, 24 Jul 2023 14:24:21 +0000
Message-ID: <244648.c1648019787@nixpkgs.nixlore.dev>
In-Reply-To: <244648@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648#issuecomment-1648019787
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn `patchDylib` uses the same mechanism as `makeWrapper`, which doesn't automatically wrap either. https://github.com/NixOS/nixpkgs/blob/48273d596109a034cf154e450dee69705ca2d620/pkgs/top-level/all-packages.nix#L1209-L1221

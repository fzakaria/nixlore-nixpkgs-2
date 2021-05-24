From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.0.3 -> 21.1.1
Date: Mon, 24 May 2021 17:07:18 +0000
Message-ID: <119558.c847199186@nixpkgs.nixlore.dev>
In-Reply-To: <119558@nixpkgs.nixlore.dev>
References: <119558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119558#issuecomment-847199186
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin is because `libGL` is "intentionally" affected in there; see `pkgs/development/libraries/mesa/stubs.nix`.

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Properly add /nix/ and /nix/store/ first to layer.tar
Date: Sun, 24 May 2020 10:43:17 +0000
Message-ID: <88762.c633211726@nixpkgs.nixlore.dev>
In-Reply-To: <88762@nixpkgs.nixlore.dev>
References: <88762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88762#issuecomment-633211726
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should not hardcode `/nix/store`. Instead, use `builtins.storeDir` for portability.

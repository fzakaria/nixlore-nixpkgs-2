From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beat singularity-tools up to shape
Date: Mon, 20 Jun 2022 17:45:30 +0000
Message-ID: <177908.c1160704116@nixpkgs.nixlore.dev>
In-Reply-To: <177908@nixpkgs.nixlore.dev>
References: <177908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177908#issuecomment-1160704116
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see now. It appears that `createEmptyImage` never uses `size` at eval time, so we could rewrite it to relax the constraint
> https://github.com/NixOS/nixpkgs/blob/4b31cc7551cbc795e30670d09845acdeb0f41651/pkgs/build-support/vm/default.nix#L280

Great! `dockerTools` would also benefits from that.

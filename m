From: "JakDar" <JakDar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zap: fix wrapper always overwritting user config
Date: Sun, 08 Jan 2023 13:59:04 +0000
Message-ID: <164777.c1374843024@nixpkgs.nixlore.dev>
In-Reply-To: <164777@nixpkgs.nixlore.dev>
References: <164777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164777#issuecomment-1374843024
X-GitHub-Login: JakDar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Et7f3  Do you mean an approach like [this one](https://github.com/nixos/nixpkgs/blob/17eacc7cd05ef560e320a71f23d8bc7d4ddee5fe/pkgs/os-specific/linux/firmware/facetimehd-firmware/default.nix) with `unpack`?

That is writing writeScriptBin + copying result in `installPhase`? 
If so, I can take a stab at it ;)

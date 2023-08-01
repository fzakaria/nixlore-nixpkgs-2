From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: mostly noop: refer to `src.name` or similar in `sourceRoot` where appropriate
Date: Tue, 01 Aug 2023 11:16:37 +0000
Message-ID: <245388.c1660108655@nixpkgs.nixlore.dev>
In-Reply-To: <245388@nixpkgs.nixlore.dev>
References: <245388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245388#issuecomment-1660108655
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, well, your change will work if you add `finalAttrs` there, but this is a one-shot fix for the whole Nixpkgs, so I'd rather somebody just merge this. Diff of `nix-env` outputs still shows only `nixos-install-tools`, and now also `qrcodegen` and `notcurses` (it depends on `qrcodegen`) changing. So, still, basically a noop change build-wise.

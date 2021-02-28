From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnbd: init at 1.7.2
Date: Sun, 28 Feb 2021 16:59:37 +0000
Message-ID: <114612.c787483558@nixpkgs.nixlore.dev>
In-Reply-To: <114612@nixpkgs.nixlore.dev>
References: <114612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114612#issuecomment-787483558
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, cross-compilation (aarch64) also seems to work properly:

`nix build https://github.com/AndersonTorres/nixpkgs/archive/new-libnbd.zip#pkgsCross.aarch64-multiplatform.libnbd`

From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] webkitgtk: Fix Darwin issues
Date: Thu, 25 May 2023 02:12:39 +0000
Message-ID: <126101.c1562160726@nixpkgs.nixlore.dev>
In-Reply-To: <126101@nixpkgs.nixlore.dev>
References: <126101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126101#issuecomment-1562160726
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been a while -- just checked out this branch and tried to `nix build .#webkitgtk`, which fails due to `aften-0.0.8` not being supported on `aarch64-darwin`.

From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Mon, 18 Sep 2023 20:50:44 +0000
Message-ID: <245433.c1724355370@nixpkgs.nixlore.dev>
In-Reply-To: <245433@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#issuecomment-1724355370
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [tes3mp](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/games/openmw/tes3mp.nix#L90) also needs a fix now in the scope of this PR. Removing the old attribute override on the patch should be sufficient.

Good catch! Since this version of tes3mp is still based on openmw-0.47.0 shouldn't we be including the patch though?

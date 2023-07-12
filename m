From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: 2020-03-09 -> 2024-05-13
Date: Wed, 12 Jul 2023 19:00:42 +0000
Message-ID: <221306.c1633055082@nixpkgs.nixlore.dev>
In-Reply-To: <221306@nixpkgs.nixlore.dev>
References: <221306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221306#issuecomment-1633055082
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is already gn of 2021-08-08 in nixpkgs, and this version already includes risc-v support. https://github.com/NixOS/nixpkgs/blob/b4fc1d4a6f6cfdebf711fd00be7a5f13ace2af1b/pkgs/development/tools/build-managers/gn/rev1924.nix

Bump of default gn version may introduce breakage in dependent packages, as gn provides no guarantees for backwards compatibility. Maybe just explicitly use `gn1924` for dependencies needed in RISC-V?

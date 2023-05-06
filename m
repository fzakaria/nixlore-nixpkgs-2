From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Fix lvm2 sd stage 1 tests
Date: Sat, 06 May 2023 18:00:04 +0000
Message-ID: <230366.c1537192594@nixpkgs.nixlore.dev>
In-Reply-To: <230366@nixpkgs.nixlore.dev>
References: <230366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230366#issuecomment-1537192594
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It only builds a system image, containing a nix store

This is what I meant by store image, and what I expected to be disabled by `useNixStoreImage = false`. But if I check the derivation closure for the test, I do find a derivation called `nixos-disk-image` containing a roughly 1G disk image file.

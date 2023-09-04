From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: enum type for supportedFilesystems
Date: Mon, 04 Sep 2023 14:38:40 +0000
Message-ID: <253003.r1609668372@nixpkgs.nixlore.dev>
In-Reply-To: <253003@nixpkgs.nixlore.dev>
References: <253003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253003#pullrequestreview-1609668372
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This probably should include special filesystems like `tmpfs` or `ramfs` as well. I'm using impermanence, and I've set `fileSystems."/".fsType = "tmpfs";` in my configuration. This breaks in https://github.com/NixOS/nixpkgs/blob/da5adce0ffaff10f6d0fee72a02a5ed9d01b52fc/nixos/modules/tasks/filesystems.nix#L330 with this change.

More generally, how can we be sure that this in an exhaustive list of filesystems?

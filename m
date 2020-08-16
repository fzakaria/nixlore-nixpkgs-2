From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles.packages: fix an edge case
Date: Sun, 16 Aug 2020 08:33:42 +0000
Message-ID: <95565.c674498303@nixpkgs.nixlore.dev>
In-Reply-To: <95565@nixpkgs.nixlore.dev>
References: <95565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95565#issuecomment-674498303
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's also worth adding extra checking code into `symlinkJoin` to hard-fail in case some of the paths contain a symlink that expands to a directory, as that problem seems difficult to anticipate in some cases.

From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/.../systemd-boot: allow systemd with point releases
Date: Sat, 02 Oct 2021 07:48:32 +0000
Message-ID: <140242.c932703664@nixpkgs.nixlore.dev>
In-Reply-To: <140242@nixpkgs.nixlore.dev>
References: <140242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140242#issuecomment-932703664
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More precise versioning possibly changed in https://github.com/systemd/systemd/commit/681bd2c524ed71ac04045c90884ba8d55eee7b66.

CC @andir @edolstra @flokli @Kloenk 

Perhaps that means that \d+([.]\d+)* is too restrictive as well. Do we want to allow completely arbitrary strings?

I also noticed that `nixos/tests/systemd-boot.nix` boot test relies on 3-digit string in `.efi`. Is it a big concern? Should be fixed? https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/systemd-boot.nix#L82

CC @danielfullmer

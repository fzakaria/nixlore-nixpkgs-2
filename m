From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: Don't use systemd with clang
Date: Sun, 19 Feb 2023 02:55:50 +0000
Message-ID: <195977.c1435828159@nixpkgs.nixlore.dev>
In-Reply-To: <195977@nixpkgs.nixlore.dev>
References: <195977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195977#issuecomment-1435828159
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsi686Linux.dbus builds + should probably use badPlatforms because we now use `, enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal
`

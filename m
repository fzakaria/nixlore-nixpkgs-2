From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu_top: fix GUI mode missing x11 and wayland libs
Date: Thu, 04 May 2023 06:19:35 +0000
Message-ID: <229793.rc1184583485@nixpkgs.nixlore.dev>
In-Reply-To: <229793.patch.de9e53d994e6@nixpkgs.nixlore.dev>
References: <229793@nixpkgs.nixlore.dev> <229793.patch.de9e53d994e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229793#discussion_r1184583485
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/amdgpu_top/default.nix b/pkgs/tools/system/amdgpu_top/default.nix

Thanks! With your fix both GUI and TUI works.

1 package built:
amdgpu_top

$ /nix/store/wpamvpqyd3484vl1fric4cx1x92v6pxf-nix-2.13.3/bin/nix-shell /home/geri/.cache/nixpkgs-review/pr-229793-2/shell.nix

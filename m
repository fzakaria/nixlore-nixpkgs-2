From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Thu, 28 Mar 2024 00:35:22 +0000
Message-ID: <112046.c2024201311@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-2024201311
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news everyone, someone figured a way to package it and it's working, so I just adapted it to work the nixpkgs way.

If you are interested in pushing it to nixpkgs (I really don't want to maintain it), you will need to pack [filepicker](https://codeberg.org/wolfangaukang/nix-agordoj/src/branch/main/pkgs/filepicker/default.nix) (could be internal to the same vdhcoapp package) and [this one](https://codeberg.org/wolfangaukang/nix-agordoj/src/branch/main/pkgs/vdhcoapp/default.nix).

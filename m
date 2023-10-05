From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron No GSettings schemas are installed on the system
Date: Thu, 05 Oct 2023 08:20:38 +0000
Message-ID: <258560.c1748355282@nixpkgs.nixlore.dev>
In-Reply-To: <258560@nixpkgs.nixlore.dev>
References: <258560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258560#issuecomment-1748355282
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pre-built is using wrapGAppsHook https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/electron/binary/generic.nix
So it should be a ok solution for the source built too.

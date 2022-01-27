From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtwebkit: fix build for darwin x86
Date: Thu, 27 Jan 2022 13:36:22 +0000
Message-ID: <156809.c1023218114@nixpkgs.nixlore.dev>
In-Reply-To: <156809@nixpkgs.nixlore.dev>
References: <156809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156809#issuecomment-1023218114
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @siraben are those breakages on aarch64 related to this?

Essentially the whole Qt is marked as broken on aarch64-darwin at the moment (via setting broken in `qtbase.nix`). Not related to this PR.

More info: https://github.com/NixOS/nixpkgs/blob/3445b70e5bdda6ec5bfdd43d61510ca2cbb5936c/pkgs/development/libraries/qt-5/modules/qtbase.nix#L365-L370

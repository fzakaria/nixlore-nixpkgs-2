From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Mon, 26 Dec 2022 01:30:05 +0000
Message-ID: <201859.c1364790090@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1364790090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scons 4 has no sconsPackages. Also the [patchPhase](https://github.com/NixOS/nixpkgs/blob/159873ac61f622be94d4f58178acf7bb322ffe59/pkgs/applications/audio/nova-filters/default.nix#L15) should be replaced with postPatch while you change the package.

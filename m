From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFHSEnv: disable multiArch by default
Date: Fri, 05 Jan 2024 23:45:26 +0000
Message-ID: <240860.c1879386906@nixpkgs.nixlore.dev>
In-Reply-To: <240860@nixpkgs.nixlore.dev>
References: <240860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240860#issuecomment-1879386906
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason to keep `multiArch = false` in many packages? (14)

Plus one that does this:
https://github.com/NixOS/nixpkgs/blob/0fa5a936f203acc1b11ed20fe002320944a8363b/pkgs/applications/misc/notesnook/default.nix#L50-L51

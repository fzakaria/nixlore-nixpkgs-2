From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.4 -> 1.5.1
Date: Mon, 01 May 2023 15:56:13 +0000
Message-ID: <229201.rc1181677249@nixpkgs.nixlore.dev>
In-Reply-To: <229201.rc1181418119@nixpkgs.nixlore.dev>
References: <229201@nixpkgs.nixlore.dev> <229201.rc1181418119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229201#discussion_r1181677249
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/yarn.nix b/pkgs/servers/web-apps/plausible/yarn.nix

IIRC we generally commit `yarn.nix` into `nixpkgs` because it'd require IFD (import-from-derivation) to build it and it's currently prohibited for nixpkgs to use that.

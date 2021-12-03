From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns-admin: fix and add module
Date: Fri, 03 Dec 2021 19:19:04 +0000
Message-ID: <147714.rc762185985@nixpkgs.nixlore.dev>
In-Reply-To: <147714.patch.368b22d09b15@nixpkgs.nixlore.dev>
References: <147714@nixpkgs.nixlore.dev> <147714.patch.368b22d09b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147714#discussion_r762185985
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1019,6 +1019,7 @@
>    ./services/web-apps/plantuml-server.nix
>    ./services/web-apps/plausible.nix
>    ./services/web-apps/pgpkeyserver-lite.nix
> +  ./services/web-apps/powerdns-admin.nix

We should also add a line to the release notes for the new module.

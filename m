From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Sun, 22 Jan 2023 01:09:16 +0000
Message-ID: <211172.rc1083375585@nixpkgs.nixlore.dev>
In-Reply-To: <211172.r1264706565@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev> <211172.r1264706565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#discussion_r1083375585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/2/10/default.nix b/pkgs/tools/package-management/nix/2/10/default.nix
> @@ -0,0 +1,20 @@
> +{ common

The path of this file should be ``pkgs/tools/package-management/nix/2.10.nix``

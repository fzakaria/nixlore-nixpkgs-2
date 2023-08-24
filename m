From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 24 Aug 2023 09:42:08 +0000
Message-ID: <237439.rc1304075233@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1303809442@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1303809442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1304075233
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/by-name/check-references/README.md b/pkgs/test/by-name/check-references/README.md
> @@ -0,0 +1,3 @@
> +Usage: nix-reference-check [FILES]

This is outdated, the check is now in https://github.com/NixOS/nixpkgs/pull/250885, called `nixpkgs-check-by-name <NIXPKGS>`, and there's no support for files (it takes a Nixpkgs path now).

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Sun, 23 Jan 2022 21:18:30 +0000
Message-ID: <152936.rc790332286@nixpkgs.nixlore.dev>
In-Reply-To: <152936.rc785527664@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.rc785527664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r790332286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,73 @@
> +{ pname, version, src, branchDesc, branchName

You don't need to add this. Just drop the unused inputs for now so that we can get this merged.

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-scheduler: init at 2.0.1
Date: Sat, 08 Oct 2022 21:48:16 +0000
Message-ID: <195082.rc990699040@nixpkgs.nixlore.dev>
In-Reply-To: <195082.patch.e12ac4127913@nixpkgs.nixlore.dev>
References: <195082@nixpkgs.nixlore.dev> <195082.patch.e12ac4127913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195082#discussion_r990699040
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-scheduler/default.nix b/pkgs/os-specific/linux/system76-scheduler/default.nix
> @@ -0,0 +1,36 @@
> +{ bcc, pkg-config, dbus, lib, rustPlatform, fetchFromGitHub, tree }:
> +
> +let
> +  version = "25a45add4300eab47ceb332b4ec07e1e74e4baaf";

`version` should have the format `unstable-YYYY-MM-DD`.

Also, move this let inside the derivation.

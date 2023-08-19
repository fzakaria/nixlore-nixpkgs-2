From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guilt: init at 0.37-rc1
Date: Sat, 19 Aug 2023 15:53:47 +0000
Message-ID: <250204.rc1299214366@nixpkgs.nixlore.dev>
In-Reply-To: <250204.patch.9288bd043363@nixpkgs.nixlore.dev>
References: <250204@nixpkgs.nixlore.dev> <250204.patch.9288bd043363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250204#discussion_r1299214366
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/guilt/default.nix b/pkgs/applications/version-management/guilt/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +, perl
> +, stdenv
> +, xmlto
> +}:
> +
> +let
> +  version = "0.37-rc1";
> +  sha256 = "sha256-7OgRbMGYWtGvrZxKfJe0CkpmU3AUkPebF5NyTsfXeGA=";

Please put these into the expression. There's no need here to put these in a `let`!

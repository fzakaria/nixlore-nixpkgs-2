From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zellij: 0.24.0 -> 0.25.0
Date: Tue, 22 Feb 2022 19:45:45 +0000
Message-ID: <161393.rc812299892@nixpkgs.nixlore.dev>
In-Reply-To: <161393.patch.e3cda0cdfdb4@nixpkgs.nixlore.dev>
References: <161393@nixpkgs.nixlore.dev> <161393.patch.e3cda0cdfdb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161393#discussion_r812299892
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zellij/default.nix b/pkgs/tools/misc/zellij/default.nix
> @@ -8,20 +8,22 @@
>  , openssl
>  , zellij
>  , testVersion
> +, DiskArbitration
> +, Foundation

Some minor nitpick. We sort these according to usage. Tests comes after build, so `testVersion` and `zellij` are at the end.

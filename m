From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zellij: 0.24.0 -> 0.25.0
Date: Wed, 23 Feb 2022 07:26:27 +0000
Message-ID: <161393.rc812614658@nixpkgs.nixlore.dev>
In-Reply-To: <161393.rc812299892@nixpkgs.nixlore.dev>
References: <161393@nixpkgs.nixlore.dev> <161393.rc812299892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161393#discussion_r812614658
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

Thanks.
Could you amend these changes into the "zellij: Fix building on Darwin platform" commit before I merge it?

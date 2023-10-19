From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Thu, 19 Oct 2023 17:04:43 +0000
Message-ID: <246115.rc1365867647@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1365386371@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1365386371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1365867647
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/default.nix b/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  include_expr = {
> +    val = 1;
> +  };
> +
> +  include_file = writeText "libconfig-test-include" ''
> +    val=1;
> +  '';

Thank you. This will be reading material for later!

I've updated it to a FOD, so this should be fine now.

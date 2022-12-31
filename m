From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windmill: init at 1.60.0
Date: Sat, 31 Dec 2022 14:48:31 +0000
Message-ID: <186810.rc1059653694@nixpkgs.nixlore.dev>
In-Reply-To: <186810.rc1059652034@nixpkgs.nixlore.dev>
References: <186810@nixpkgs.nixlore.dev> <186810.rc1059652034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186810#discussion_r1059653694
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/windmill/default.nix b/pkgs/servers/windmill/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-M2/tTZFV2YjrykLVELjFE9iQhzcrQtRCIXZ2EpTpuE8=";
> +  };
> +
> +  frontend-build = callPackage ./ui.nix { };
> +
> +  # a Cargo dep requires nightly rustfmt

We already use it - https://github.com/NixOS/nixpkgs/blob/54c0e4c4bb095ff374f7a29879a92aa2954e2dd0/pkgs/development/tools/rust/bindgen/unwrapped.nix#L7

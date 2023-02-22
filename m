From: "joerdav" <joerdav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xc: init at 0.0.154
Date: Wed, 22 Feb 2023 14:30:00 +0000
Message-ID: <216638.rc1114404960@nixpkgs.nixlore.dev>
In-Reply-To: <216638.rc1114382627@nixpkgs.nixlore.dev>
References: <216638@nixpkgs.nixlore.dev> <216638.rc1114382627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216638#discussion_r1114404960
X-GitHub-Login: joerdav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xc/default.nix b/pkgs/development/tools/xc/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-GJBSPO0PffGdGAHofd1crEFXJi2xqgd8Vk2/g4ff+E4=";
> +  };
> +
> +  vendorHash = "sha256-XDJdCh6P8ScSvxY55ExKgkgFQqmBaM9fMAjAioEQ0+s=";
> +
> +  subPackages = [ "cmd/xc" ];

No I think your right, I only have one binary in there so I don't have to specify.

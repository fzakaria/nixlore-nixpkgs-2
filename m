From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otpauth: init at 0.3.4
Date: Wed, 18 Aug 2021 21:26:46 +0000
Message-ID: <134717.rc691615868@nixpkgs.nixlore.dev>
In-Reply-To: <134717.patch.1c654ee011c7@nixpkgs.nixlore.dev>
References: <134717@nixpkgs.nixlore.dev> <134717.patch.1c654ee011c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134717#discussion_r691615868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpauth/default.nix b/pkgs/tools/security/otpauth/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "otpauth";
> +    rev = "v${version}";
> +    sha256 = "199kh544kx4cbsczc9anmciczi738gdc5g518ybb05h49vlb51dp";
> +  };
> +
> +  runVend = true;
> +  vendorSha256 = "1762cchqydgsf94y05dwxcrajvjr64ayi5xk1svn1xissyc7vgpv";
> +  doCheck = false;

Why not?

From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tran: init at 0.1.43
Date: Sat, 12 Nov 2022 05:02:48 +0000
Message-ID: <196252.rc1020675886@nixpkgs.nixlore.dev>
In-Reply-To: <196252.rc996455753@nixpkgs.nixlore.dev>
References: <196252@nixpkgs.nixlore.dev> <196252.rc996455753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196252#discussion_r1020675886
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tran/default.nix b/pkgs/tools/networking/tran/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-qp4g1ZLRIIz0CZ/Zey354g0j9ePE4pGb82IivLezU7s=";
> +  };
> +
> +  vendorSha256 = "sha256-JmRTI5ZBSFULfI+ki3hI8TPaS6IVP9D14r4DwK/nx1Y=";
> +
> +  subPackages = [ "." ];
> +

Thanks. Somehow missed it. Force-pushed with this.

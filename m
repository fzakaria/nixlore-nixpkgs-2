From: "j4m3s-s" <j4m3s-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tea: init at 0.7.0
Date: Sat, 13 Mar 2021 20:36:25 +0000
Message-ID: <116239.rc593797889@nixpkgs.nixlore.dev>
In-Reply-To: <116239.rc593796537@nixpkgs.nixlore.dev>
References: <116239@nixpkgs.nixlore.dev> <116239.rc593796537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116239#discussion_r593797889
X-GitHub-Login: j4m3s-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tea/default.nix b/pkgs/tools/misc/tea/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    url = "https://gitea.com/gitea/tea";
> +    rev = version;
> +    sha256 = "sha256-Kq+A6YELfBJ04t7pPnX8Ulh4NSMFn3AHggplLD9J8MY=";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  doCheck = false;

Apparently I didn't need to disable them. I removed it.

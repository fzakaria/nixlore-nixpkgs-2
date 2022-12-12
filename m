From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmaster: init at 1.0.0
Date: Mon, 12 Dec 2022 07:59:26 +0000
Message-ID: <203020.rc1045500531@nixpkgs.nixlore.dev>
In-Reply-To: <203020.patch.cab38be5a2a8@nixpkgs.nixlore.dev>
References: <203020@nixpkgs.nixlore.dev> <203020.patch.cab38be5a2a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203020#discussion_r1045500531
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/portmaster/default.nix b/pkgs/applications/networking/portmaster/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-Uw4sc6zxEkQGznjrtKnBM4Xq6segj1cjHRwAHkRLYcs=";
> +  };
> +
> +  vendorHash = "sha256-RQSArURloe8mVud5t1lgzYX8HePEloq1lKxZxQrl4C0=";
> +
> +  doCheck = false;

Why?

From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gospider: init at 1.1.2
Date: Sat, 29 Aug 2020 21:01:47 +0000
Message-ID: <96634.rc479689853@nixpkgs.nixlore.dev>
In-Reply-To: <96634.patch.0040069802ba@nixpkgs.nixlore.dev>
References: <96634@nixpkgs.nixlore.dev> <96634.patch.0040069802ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96634#discussion_r479689853
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gospider/default.nix b/pkgs/tools/security/gospider/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "gospider";
> +    rev = "v${version}";
> +    sha256 = "112bf0i5rkfssqbc55y46w237c0yilxamm5swys9ywir5k38nn1l";
> +  };
> +
> +  vendorSha256 = "0j6pngcdjral95zjxicq2d94xigwjk1vl1birq84j25kjr27yb2n";
> +
> +  doCheck = false;

Comment about why the tests fail?

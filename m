From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rke: init at 1.4.1
Date: Wed, 30 Nov 2022 09:06:33 +0000
Message-ID: <203712.rc1035702955@nixpkgs.nixlore.dev>
In-Reply-To: <203712.rc1035547096@nixpkgs.nixlore.dev>
References: <203712@nixpkgs.nixlore.dev> <203712.rc1035547096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203712#discussion_r1035702955
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke/default.nix b/pkgs/applications/networking/cluster/rke/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "rancher";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-0tHTndcHemmh7XS3Wg943s0MsAzFHfnyBEMO3h/79K0=";
> +  };
> +
> +  vendorHash = "sha256-zV1lrJhzrUAcEk6jYLCFrHcYw3CZart46qXErCTjZyQ=";
> +

awesome, I was really stuck trying to figure out which variable it was and how to override

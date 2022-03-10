From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-call-stack: Init at 0.1.6
Date: Thu, 10 Mar 2022 13:10:39 +0000
Message-ID: <163463.rc823700800@nixpkgs.nixlore.dev>
In-Reply-To: <163463.patch.b4b468b81af3@nixpkgs.nixlore.dev>
References: <163463@nixpkgs.nixlore.dev> <163463.patch.b4b468b81af3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163463#discussion_r823700800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-call-stack/default.nix b/pkgs/development/tools/rust/cargo-call-stack/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "japaric";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "00ka0yx3114wmpngs44fv2j3r6jxh1v1w9kzzmbklynpi3wmb65b";
> +  };
> +
> +  cargoPatches = [ ./add-Cargo-lock.patch ];

Could we use fetchCrate to avoid this?

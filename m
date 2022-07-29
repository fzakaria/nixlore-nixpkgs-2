From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-call-stack: Init at 0.1.6
Date: Fri, 29 Jul 2022 13:58:48 +0000
Message-ID: <163463.rc933303097@nixpkgs.nixlore.dev>
In-Reply-To: <163463.rc823700800@nixpkgs.nixlore.dev>
References: <163463@nixpkgs.nixlore.dev> <163463.rc823700800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163463#discussion_r933303097
X-GitHub-Login: figsoda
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

there is also a new release that has a Cargo.lock

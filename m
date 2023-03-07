From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] youtube-tui: init at 0.7.0
Date: Tue, 07 Mar 2023 00:07:36 +0000
Message-ID: <219832.rc1127186587@nixpkgs.nixlore.dev>
In-Reply-To: <219832.rc1127181372@nixpkgs.nixlore.dev>
References: <219832@nixpkgs.nixlore.dev> <219832.rc1127181372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219832#discussion_r1127186587
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/youtube-tui/default.nix b/pkgs/applications/video/youtube-tui/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.7.0";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "sha256-Rz13mGqxfCU+6k2Ejvk+ZoaLirDT6VkmAIhvFdNRvuI=";
> +  };
> +  cargoHash = "sha256-qcWuh8qaOQBBebdX3D01k5yXZfifbFC+ZP0d6bJeOr0=";
> +  nativeBuildInputs = [ pkg-config python3 ];

Got it, xcb needs it.

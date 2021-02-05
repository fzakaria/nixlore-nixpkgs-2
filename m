From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: init at 0.10.1
Date: Fri, 05 Feb 2021 16:55:03 +0000
Message-ID: <112004.rc571109140@nixpkgs.nixlore.dev>
In-Reply-To: <112004.patch.6aaa89b38da1@nixpkgs.nixlore.dev>
References: <112004@nixpkgs.nixlore.dev> <112004.patch.6aaa89b38da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112004#discussion_r571109140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tremor-rs/default.nix b/pkgs/tools/misc/tremor-rs/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "tremor-runtime";
> +    rev = "v${version}";
> +    sha256 = "sha256-fSyIwA9duYVRwrfbSnj6lqxpMlvKO0HWuoE34wSxsaw=";
> +  };
> +
> +  cargoSha256 = "sha256-6yJPlCYuQnSg3xDG/WwoUoHsYGsW7MlegmckhJKildc=";
> +
> +  nativeBuildInputs = [ cmake pkg-config clang gcc ];

Do we really need clang and gcc on linux and darwin?

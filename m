From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune-kind: init at 0.1.3
Date: Tue, 10 Oct 2023 03:26:48 +0000
Message-ID: <260020.rc1351319325@nixpkgs.nixlore.dev>
In-Reply-To: <260020.rc1350727296@nixpkgs.nixlore.dev>
References: <260020@nixpkgs.nixlore.dev> <260020.rc1350727296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260020#discussion_r1351319325
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fortune-kind/package.nix b/pkgs/by-name/fo/fortune-kind/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-q4r1Qdyh2L1vTi+CKln+a9lKGgyRAhvg1aJRd0CIEJs=";
> +  };
> +
> +  cargoHash = "sha256-ArVOGWaKbge8nxxGpAT8TttFZYJpuFF5u/tHYC9Qkeo=";
> +
> +  nativeBuildInputs = [ makeWrapper installShellFiles ];

OHHH didn't know this, that's cool!

From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: init at 2.3.1
Date: Thu, 21 Apr 2022 23:47:12 +0000
Message-ID: <169645.rc855668956@nixpkgs.nixlore.dev>
In-Reply-To: <169645.rc855663762@nixpkgs.nixlore.dev>
References: <169645@nixpkgs.nixlore.dev> <169645.rc855663762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169645#discussion_r855668956
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-shell/default.nix b/pkgs/tools/security/yubihsm-shell/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Yubico";
> +    repo = "yubihsm-shell";
> +    rev = version;
> +    sha256 = "sha256-D0kXiwc+i6mKA4oHuHjgXUmLMsmY5o/VI+1aCWtNjC0=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config cmake openssl help2man ];

I saw openssl in a bunch of nativeBuildInputs elsewhere in nixpkgs that have openssl in them (probably wrongly), I suppose I didn't think too critically in my copy-pasting efforts! Will fix this now.

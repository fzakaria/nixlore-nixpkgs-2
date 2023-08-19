From: "JaviMerino" <JaviMerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guilt: init at 0.37-rc1
Date: Sat, 19 Aug 2023 15:58:31 +0000
Message-ID: <250204.rc1299214871@nixpkgs.nixlore.dev>
In-Reply-To: <250204.rc1299214528@nixpkgs.nixlore.dev>
References: <250204@nixpkgs.nixlore.dev> <250204.rc1299214528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250204#discussion_r1299214871
X-GitHub-Login: JaviMerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/guilt/default.nix b/pkgs/applications/version-management/guilt/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jeffpc";
> +    repo = "guilt";
> +    rev = "v${version}";
> +    inherit sha256;
> +  };
> +
> +  doCheck = true;

[It is not](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-doCheck).

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune-kind: init at 0.1.3
Date: Mon, 09 Oct 2023 19:34:29 +0000
Message-ID: <260020.rc1350727296@nixpkgs.nixlore.dev>
In-Reply-To: <260020.patch.fa9985b9daad@nixpkgs.nixlore.dev>
References: <260020@nixpkgs.nixlore.dev> <260020.patch.fa9985b9daad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260020#discussion_r1350727296
X-GitHub-Login: eclairevoyant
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

```suggestion
  nativeBuildInputs = [ makeBinaryWrapper installShellFiles ];
```
slightly preferred if possible, as mentioned in https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper

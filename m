From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: init at 0.2.0
Date: Sun, 10 Sep 2023 08:17:46 +0000
Message-ID: <218422.rc1320720341@nixpkgs.nixlore.dev>
In-Reply-To: <218422.patch.b93460e13404@nixpkgs.nixlore.dev>
References: <218422@nixpkgs.nixlore.dev> <218422.patch.b93460e13404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218422#discussion_r1320720341
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/default.nix b/pkgs/tools/networking/rosenpass/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-KU/FfiaDqtAxg6/66PrI1zJ3SZBnnVUYOlc24WYJNLY=";
> +  };
> +
> +  cargoLock.lockFile = src + "/Cargo.lock";

```suggestion
  cargoHash = "sha256-g2w3lZXQ3Kg3ydKdFs8P2lOPfIkfTbAF0MhxsJoX/E4=";
```

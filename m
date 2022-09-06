From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riff: init at 1.0.0
Date: Tue, 06 Sep 2022 20:11:02 +0000
Message-ID: <190026.rc964125630@nixpkgs.nixlore.dev>
In-Reply-To: <190026.patch.f8d1a4b98184@nixpkgs.nixlore.dev>
References: <190026@nixpkgs.nixlore.dev> <190026.patch.f8d1a4b98184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190026#discussion_r964125630
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/riff/default.nix b/pkgs/development/tools/riff/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-q1cI7G/c7kVwMFMjbmdbNdrU6GHVmxTxcLbAfLaMEYU=";
> +  };
> +
> +  cargoSha256 = "sha256-vmv7SOQqAPzYgKoTJKdiRrJ5t8iU1QlZy+VSlv8FRQE";
> +
> +  nativeBuildInputs = [ pkg-config ];

```suggestion
  nativeBuildInputs = [ makeWrapper pkg-config ];
```

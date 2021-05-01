From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] efm-langserver: init at 0.0.31
Date: Sat, 01 May 2021 18:15:12 +0000
Message-ID: <121384.rc624545442@nixpkgs.nixlore.dev>
In-Reply-To: <121384.patch.75c3a68e2269@nixpkgs.nixlore.dev>
References: <121384@nixpkgs.nixlore.dev> <121384.patch.75c3a68e2269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121384#discussion_r624545442
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/efm-langserver/default.nix b/pkgs/development/tools/efm-langserver/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "mattn";
> +    repo = "efm-langserver";
> +    rev = "v${version}";
> +    sha256 = "sha256-/G3GF4tz0MzR74aLKViKm03jT8e1MOzAjSpq9Aof5n8=";
> +  };
> +
> +  modSha256 = vendorSha256;
> +  vendorSha256 = "sha256-tca+1SRrFyvU8ttHmfMFiGXd1A8rQSEWm1Mc2qp0EfI=";

only vendorSha is used for buildGoModule https://nixos.org/manual/nixpkgs/stable/#ssec-go-modules
```suggestion
  vendorSha256 = "sha256-tca+1SRrFyvU8ttHmfMFiGXd1A8rQSEWm1Mc2qp0EfI=";
```

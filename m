From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rot8: init at 0.1.5
Date: Sun, 03 Sep 2023 20:56:54 +0000
Message-ID: <253177.rc1314315621@nixpkgs.nixlore.dev>
In-Reply-To: <253177.patch.f07ef496bc46@nixpkgs.nixlore.dev>
References: <253177@nixpkgs.nixlore.dev> <253177.patch.f07ef496bc46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253177#discussion_r1314315621
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rot8/default.nix b/pkgs/tools/misc/rot8/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "efernau";
> +    repo = pname;
> +    rev = "7ed926f6d94a999cd2cb702af9f3de0f566095b1";
> +    sha256 = "sha256-i+VLVA/XKZiFPEeFHR3CpZKi8CWA/tiaZJerciqQHJ0=";
> +  };
> +
> +  cargoSha256 = "sha256-Zz3RK79pMBn9JcpOVHf8vrvQzOJuV7anm136HcTBhJE=";

```suggestion
  cargoHash = "sha256-Zz3RK79pMBn9JcpOVHf8vrvQzOJuV7anm136HcTBhJE=";
```

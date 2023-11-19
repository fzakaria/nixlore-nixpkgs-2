From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libation: init at 11.1.0
Date: Sun, 19 Nov 2023 19:26:03 +0000
Message-ID: <252999.rc1398479955@nixpkgs.nixlore.dev>
In-Reply-To: <252999.r1738708714@nixpkgs.nixlore.dev>
References: <252999@nixpkgs.nixlore.dev> <252999.r1738708714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252999#discussion_r1398479955
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/libation/default.nix b/pkgs/applications/misc/libation/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "rmcrackan";
> +    repo = "Libation";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-PNsGIQ2h3r9y/m+3s9pmSQSXm6h5Z2GEvsgXSyeGvFs=";
> +  };
> +  sourceRoot = "source/Source";

```suggestion
  sourceRoot = "${src.name}/Source";
```

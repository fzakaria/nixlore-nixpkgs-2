From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xk6: init at 0.6.1
Date: Sat, 03 Dec 2022 08:58:14 +0000
Message-ID: <163018.rc1038751997@nixpkgs.nixlore.dev>
In-Reply-To: <163018.patch.ae17257ea319@nixpkgs.nixlore.dev>
References: <163018@nixpkgs.nixlore.dev> <163018.patch.ae17257ea319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163018#discussion_r1038751997
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/k6/xk6.nix b/pkgs/development/tools/k6/xk6.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "xk6";
> +  version = "0.6.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "grafana";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-3jA4e7EL/7wMETjX15JMmTMLCb+b+4MW6XhHeyj+dO8=";

nit
```suggestion
    hash = "sha256-3jA4e7EL/7wMETjX15JMmTMLCb+b+4MW6XhHeyj+dO8=";
```

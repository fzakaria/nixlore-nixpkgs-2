From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipdeptree: init at 2.2.1
Date: Mon, 14 Mar 2022 23:54:22 +0000
Message-ID: <164013.rc826469964@nixpkgs.nixlore.dev>
In-Reply-To: <164013.patch.e1275103bc23@nixpkgs.nixlore.dev>
References: <164013@nixpkgs.nixlore.dev> <164013.patch.e1275103bc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164013#discussion_r826469964
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "naiquevin";
> +    repo = "pipdeptree";
> +    rev = "${version}";
> +    sha256 = "sha256-CL0li/79qptOtOGLwder5s0+6zv7+PUnl+bD6p+XBtA=";
> +  };
> +
> +  nativeBuildInputs = [ ];

```suggestion
```

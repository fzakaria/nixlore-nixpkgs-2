From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gossa: init at 0.2.2
Date: Fri, 24 Feb 2023 20:36:37 +0000
Message-ID: <217698.rc1117614175@nixpkgs.nixlore.dev>
In-Reply-To: <217698.patch.1746d534ee56@nixpkgs.nixlore.dev>
References: <217698@nixpkgs.nixlore.dev> <217698.patch.1746d534ee56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217698#discussion_r1117614175
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gossa/default.nix b/pkgs/applications/networking/gossa/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "pldubouilh";
> +    repo = "gossa";
> +    sha256 = "sha256-eMO9aoI+otGQcvBUJtxciQ7yhUidYizLrDjMVchH3qA=";
> +    fetchSubmodules = true;
> +  };
> +

#177698
```suggestion

  ldflags = [ "-s" "-w" ];

```

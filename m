From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.1.35 -> 2.2.1
Date: Sat, 08 May 2021 19:06:29 +0000
Message-ID: <121643.rc628785079@nixpkgs.nixlore.dev>
In-Reply-To: <121643.patch.c9afcce265b5@nixpkgs.nixlore.dev>
References: <121643@nixpkgs.nixlore.dev> <121643.patch.c9afcce265b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121643#discussion_r628785079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +buildPythonPackage rec {
> +  version = "0.11.13";
> +  pname = "awscrt";
> +
> +  buildInputs = [ gcc10 ];
> +
> +  nativeBuildInputs = [ cmake perl mock ];

```suggestion
  nativeBuildInputs = [ cmake gcc perl ];
```

Mock most likely goes into checkInputs.

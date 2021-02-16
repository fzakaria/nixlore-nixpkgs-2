From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopass-jsonapi: init at 1.11.1
Date: Tue, 16 Feb 2021 07:49:56 +0000
Message-ID: <113273.rc576610009@nixpkgs.nixlore.dev>
In-Reply-To: <113273.patch.64db5303827f@nixpkgs.nixlore.dev>
References: <113273@nixpkgs.nixlore.dev> <113273.patch.64db5303827f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113273#discussion_r576610009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gopass/jsonapi.nix b/pkgs/tools/security/gopass/jsonapi.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "03xhza7n92xg12z83as9qdvvc0yx1qy6q0c7i4njvng594f9a8x2";
> +  };
> +
> +  vendorSha256 = "0d4fyppsdfzvmjb0qvpnfnw0vl6z256bly7hfb0whk6rldks60wr";
> +
> +  subPackages = [ "." ];

```suggestion
  subPackages = [ "." ];

  nativeBuildInputs = [ installShellFiles makeWrapper ];
```

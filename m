From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-doc: init at 0.3.3
Date: Tue, 11 Aug 2020 16:17:49 +0000
Message-ID: <95161.rc468702936@nixpkgs.nixlore.dev>
In-Reply-To: <95161.patch.5b494c6355c1@nixpkgs.nixlore.dev>
References: <95161@nixpkgs.nixlore.dev> <95161.patch.5b494c6355c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95161#discussion_r468702936
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-doc/default.nix b/pkgs/tools/package-management/nix-doc/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    owner = "lf-";
> +    repo = "nix-doc";
> +    sha256 = "0vd7159y5w8jjgaw51kfr3z3r50299gvw7vjchpqx3nwmdink8bh";
> +  };
> +
> +  doCheck = true;
> +  buildInputs = with pkgs; [ boost nix ];

```suggestion
  buildInputs = [ boost nix ];
```

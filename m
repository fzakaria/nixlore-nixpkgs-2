From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratarmount: init at 0.7.0
Date: Sat, 01 May 2021 17:34:00 +0000
Message-ID: <121412.rc624540332@nixpkgs.nixlore.dev>
In-Reply-To: <121412.patch.f3e2d9223ca8@nixpkgs.nixlore.dev>
References: <121412@nixpkgs.nixlore.dev> <121412.patch.f3e2d9223ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121412#discussion_r624540332
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/indexed-zstd/default.nix b/pkgs/development/python-modules/indexed-zstd/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "indexed_zstd";
> +    inherit version;
> +    sha256 = "1dy9l8aaq8n1mdi5xcpak7qfnv2bkb2rr16lhhaiksif69amx5id";
> +  };
> +
> +  buildInputs = [ pkgs.zstd ];

```suggestion
  buildInputs = [ zstd ];
```

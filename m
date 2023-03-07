From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blobfile: init at 2.0.1
Date: Tue, 07 Mar 2023 20:30:35 +0000
Message-ID: <219647.rc1128550490@nixpkgs.nixlore.dev>
In-Reply-To: <219647.patch.7e4ddf69e2f7@nixpkgs.nixlore.dev>
References: <219647@nixpkgs.nixlore.dev> <219647.patch.7e4ddf69e2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219647#discussion_r1128550490
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blobfile/default.nix b/pkgs/development/python-modules/blobfile/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "blobfile"
> +  ];
> +
> +  meta = with lib; {
> +    description = "This is a library that provides a Python-like interface for reading local and remote files from blob storage";
> +    license = licenses.mit;

```suggestion
    license = licenses.unlicense;
```

The upstream repo uses unlicense rather than MIT (see [here](https://github.com/christopher-hesse/blobfile/blob/d099063d0f732eddb63aa8a22dcfab4d605a99ea/LICENSE))

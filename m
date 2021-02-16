From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sagemaker
Date: Tue, 16 Feb 2021 23:22:53 +0000
Message-ID: <113338.rc577208894@nixpkgs.nixlore.dev>
In-Reply-To: <113338.patch.818820a2f1b8@nixpkgs.nixlore.dev>
References: <113338@nixpkgs.nixlore.dev> <113338.patch.818820a2f1b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113338#discussion_r577208894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf3-to-dict/default.nix b/pkgs/development/python-modules/protobuf3-to-dict/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "0.1.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0nibblvj3n20zvq6d73zalbjqjby0w8ji5mim7inhn7vb9dw4hhy";
> +  };
> +
> +  doCheck = false;

```suggestion
  doCheck = false;
  pythonImportsCheck = [ "protobuf_to_dict" ];
```

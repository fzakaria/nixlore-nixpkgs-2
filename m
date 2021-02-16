From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sagemaker
Date: Tue, 16 Feb 2021 23:23:21 +0000
Message-ID: <113338.rc577209096@nixpkgs.nixlore.dev>
In-Reply-To: <113338.patch.29294210ab89@nixpkgs.nixlore.dev>
References: <113338@nixpkgs.nixlore.dev> <113338.patch.29294210ab89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113338#discussion_r577209096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sagemaker/default.nix b/pkgs/development/python-modules/sagemaker/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "2.24.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1j1a058ic00yxnf0cc364fzn82pacih5ffrh5s4dw1q4s3by4cvd";
> +  };
> +
> +  doCheck = false;

```suggestion
  doCheck = false;
  pythonImportsCheck = [ "sagemaker" ];
```

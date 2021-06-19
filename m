From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jrsonnet: init at 0.3.8
Date: Sat, 19 Jun 2021 06:17:47 +0000
Message-ID: <127401.rc654755665@nixpkgs.nixlore.dev>
In-Reply-To: <127401.patch.be9ef6c5480a@nixpkgs.nixlore.dev>
References: <127401@nixpkgs.nixlore.dev> <127401.patch.be9ef6c5480a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127401#discussion_r654755665
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jrsonnet/default.nix b/pkgs/development/compilers/jrsonnet/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    owner = "CertainLach";
> +    repo = "jrsonnet";
> +    sha256 = "sha256-u6P/j7j6S7iPQQh00YFtp2G9Kt4xdWJGsxbuBjvHHZ4=";
> +  };
> +
> +  postInstall = ''
> +    ls target

```suggestion
```
this serves no purpose

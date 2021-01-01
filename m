From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monsoon: init at 0.6.0
Date: Fri, 01 Jan 2021 02:33:32 +0000
Message-ID: <107640.rc550721059@nixpkgs.nixlore.dev>
In-Reply-To: <107640.patch.27dd0ce37eb5@nixpkgs.nixlore.dev>
References: <107640@nixpkgs.nixlore.dev> <107640.patch.27dd0ce37eb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107640#discussion_r550721059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/monsoon/default.nix b/pkgs/tools/security/monsoon/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "01c84s11m645mqaa2vdnbsj0kb842arqjhicgjv0ahb7qdw65zz4";
> +  };
> +
> +  vendorSha256 = "1g84az07hv8w0jha2yl4f5jm0p9nkbawgw9l7cpmn8ckbfa54l7q";
> +
> +  # tests fails on darwin
> +  doCheck = (!stdenv.isDarwin);

```suggestion
  doCheck = !stdenv.isDarwin;
```

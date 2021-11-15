From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mani cli tool
Date: Mon, 15 Nov 2021 23:28:38 +0000
Message-ID: <146157.rc749758632@nixpkgs.nixlore.dev>
In-Reply-To: <146157.patch.fb2b2f8ab27f@nixpkgs.nixlore.dev>
References: <146157@nixpkgs.nixlore.dev> <146157.patch.fb2b2f8ab27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146157#discussion_r749758632
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mani/default.nix b/pkgs/development/tools/mani/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-9rcgPeYFHdIN73K0zGPEHqFFLFkVYkNYRXJ+0/Zo4zI=";
> +  };
> +
> +  vendorSha256 = "sha256-ZivzDfjx2djzS0Xm3GISK3zpB5fUUMgy2o4Ti1Z9wMM=";
> +
> +  # Skip tests
> +  checkPhase = null;

```suggestion
  # Skip tests
  doCheck = false;
```
Can you please add a comment why we are skipping the checks?

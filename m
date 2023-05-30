From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yor: init at 0.1.177
Date: Tue, 30 May 2023 17:10:56 +0000
Message-ID: <233612.rc1210579407@nixpkgs.nixlore.dev>
In-Reply-To: <233612.patch.664f51821a84@nixpkgs.nixlore.dev>
References: <233612@nixpkgs.nixlore.dev> <233612.patch.664f51821a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233612#discussion_r1210579407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/yor/default.nix b/pkgs/applications/networking/cluster/yor/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "bridgecrewio";
> +    repo = pname;
> +    rev = "${version}";
> +    hash = "sha256-tOYRd3LxSlAvXCW89LAm4GWWukDBZhsgYIWYlEVKokE=";
> +  };
> +
> +  vendorHash =
> +    "sha256-ZeTjGmlu8LndD2DKNncPzlpECdvkOjfwaVvV6S3sL9E=";

```suggestion
  vendorHash = "sha256-ZeTjGmlu8LndD2DKNncPzlpECdvkOjfwaVvV6S3sL9E=";
```

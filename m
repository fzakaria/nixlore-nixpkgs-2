From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kapp: init at 0.34.0
Date: Sat, 19 Dec 2020 06:31:01 +0000
Message-ID: <106768.rc546200242@nixpkgs.nixlore.dev>
In-Reply-To: <106768.patch.6eca0cb40b5b@nixpkgs.nixlore.dev>
References: <106768@nixpkgs.nixlore.dev> <106768.patch.6eca0cb40b5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106768#discussion_r546200242
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/kapp/default.nix b/pkgs/tools/networking/kapp/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "vmware-tanzu";
> +    repo = "carvel-kapp";
> +    rev = "v${version}";
> +    sha256 = "145909cbq4yb25r6ccpdhzfwk60q5g2hw6qdp2h6ja1ckrnvffld";
> +  };
> +
> +  goPackagePath = "github.com/vmware-tanzu/carvel-kapp";
> +

`goPackagePath` isn't needed with `buildGoModule`.

```suggestion
```

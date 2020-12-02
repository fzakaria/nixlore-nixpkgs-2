From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytt: init at 0.30.0
Date: Wed, 02 Dec 2020 08:59:09 +0000
Message-ID: <105071.rc533997045@nixpkgs.nixlore.dev>
In-Reply-To: <105071.patch.608665f526b7@nixpkgs.nixlore.dev>
References: <105071@nixpkgs.nixlore.dev> <105071.patch.608665f526b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105071#discussion_r533997045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ytt/default.nix b/pkgs/development/tools/ytt/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0v9wp15aj4r7wif8i897zwj3c6bg41b95kk7vi3a3bzin814qn6l";
> +  };
> +
> +  goPackagePath = "github.com/vmware-tanzu/carvel-ytt";
> +
> +  vendorSha256 = null;
> +

```suggestion

subPackages = [ "cmd/ytt" ];

```

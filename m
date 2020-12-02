From: "brhoades" <brhoades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytt: init at 0.30.0
Date: Wed, 02 Dec 2020 17:18:47 +0000
Message-ID: <105071.rc534342872@nixpkgs.nixlore.dev>
In-Reply-To: <105071.rc533997045@nixpkgs.nixlore.dev>
References: <105071@nixpkgs.nixlore.dev> <105071.rc533997045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105071#discussion_r534342872
X-GitHub-Login: brhoades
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

I'll do this, but there are no tests ran since they're tucked away in other subpackages. It does make for a smaller file overall.

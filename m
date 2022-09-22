From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP nixos/opengl: move to hardware.drivers
Date: Thu, 22 Sep 2022 14:35:25 +0000
Message-ID: <158079.rc977738504@nixpkgs.nixlore.dev>
In-Reply-To: <158079.patch.0597622af7b7@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev> <158079.patch.0597622af7b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079#discussion_r977738504
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/gpu.nix b/nixos/modules/hardware/gpu.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    hardware.drivers.enable = true;
> +
> +  };
> +

Then `relatedPackages` can be uncommented above.
```suggestion

  # uses relatedPackages
  meta.buildDocsInSandbox = false;
```

From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Wed, 16 Aug 2023 10:22:40 +0000
Message-ID: <248972.rc1295690897@nixpkgs.nixlore.dev>
In-Reply-To: <248972.patch.0824756d056e@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev> <248972.patch.0824756d056e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#discussion_r1295690897
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix
> @@ -0,0 +1,33 @@
> [...]
> +    package = coolercontrol.coolercontrold;
> +    # coolercontrold prints its version with "v" prefix
> +    version = "v${version}";
> +  };
> +
> +  meta = meta // {
> +    description = "${meta.description} (Main Daemon)";
> +  };

```suggestion
    mainProgram = "coolercontrold";
  };
```

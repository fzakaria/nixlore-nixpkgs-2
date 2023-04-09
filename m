From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infisical: init at 0.3.7
Date: Sun, 09 Apr 2023 04:37:35 +0000
Message-ID: <225258.rc1161204407@nixpkgs.nixlore.dev>
In-Reply-To: <225258.rc1161180784@nixpkgs.nixlore.dev>
References: <225258@nixpkgs.nixlore.dev> <225258.rc1161180784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225258#discussion_r1161204407
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/infisical/default.nix b/pkgs/development/tools/infisical/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +        securely sync secrets and configs across your team, devices, and infrastructure
> +      '';
> +      mainProgram = "infisical";
> +      homepage = "https://infisical.com/";
> +      downloadPage = "https://github.com/Infisical/infisical/releases/";
> +      license = licenses.mit;
> +      maintainers = [ maintainers.ivanmoreau ];
> +      platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" "aarch64-linux" ];

Per platform releases:

```
   x86_64-linux = "194akxb692xpqppakw49aywp5ma43yfcwv5imw4pm05cna0n06b1";
    x86_64-darwin = "0bgjx54c00v0nb88rzdv09g92yw9qsf2fxd8565g6fsw591va1pa";
    aarch64-linux = "0z07aikjhk9055apbvyaxdp8cgjl291fqgwgfbp9y3826q7s0riq";
    aarch64-darwin = "0garlx458jy6dpqbfd0y2p7xj9hagm815cflybbbxf5yz2v9da01";
```

Unsure if packaged upstream for other unixes but would probably need manual support.

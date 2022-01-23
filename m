From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcap: Init at 2.47.12
Date: Sun, 23 Jan 2022 14:48:17 +0000
Message-ID: <156282.rc790286879@nixpkgs.nixlore.dev>
In-Reply-To: <156282.patch.3283eff27c22@nixpkgs.nixlore.dev>
References: <156282@nixpkgs.nixlore.dev> <156282.patch.3283eff27c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156282#discussion_r790286879
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dcap/default.nix b/pkgs/tools/networking/dcap/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    ./bootstrap.sh
> +  '';
> +
> +  doCheck = true;
> +
> +  checkInputs = [
> +    cunit
> +  ];

```suggestion
  checkInputs = [ cunit ];
```

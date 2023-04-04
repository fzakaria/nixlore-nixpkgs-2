From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.oca-port: init at 0.13
Date: Tue, 04 Apr 2023 11:06:08 +0000
Message-ID: <224626.rc1157086593@nixpkgs.nixlore.dev>
In-Reply-To: <224626.patch.954953d2f447@nixpkgs.nixlore.dev>
References: <224626@nixpkgs.nixlore.dev> <224626.patch.954953d2f447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224626#discussion_r1157086593
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oca-port/default.nix b/pkgs/development/python-modules/oca-port/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +    passthru.updateScript = nix-update-script { };
> +
> +    pythonImportsCheck = [moduleName];
> +
> +    meta = with lib; {
> +      description = "Tool helping to port an addon or missing commits of an addon from one branch to another.";

```suggestion
      description = "Tool helping to port an addon or missing commits of an addon from one branch to another";
```

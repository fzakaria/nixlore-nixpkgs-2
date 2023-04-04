From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.oca-port: init at 0.13
Date: Tue, 04 Apr 2023 12:26:37 +0000
Message-ID: <224626.rc1157170892@nixpkgs.nixlore.dev>
In-Reply-To: <224626.patch.954953d2f447@nixpkgs.nixlore.dev>
References: <224626@nixpkgs.nixlore.dev> <224626.patch.954953d2f447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224626#discussion_r1157170892
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oca-port/default.nix b/pkgs/development/python-modules/oca-port/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  pythonImportsCheck = [ moduleName ];
> +
> +  meta = with lib; {
> +    description = "Tool helping to port an addon or missing commits of an addon from one branch to another";
> +    homepage = "https://github.com/OCA/oca-port";
> +    license = licenses.lgpl3;

```suggestion
    license = licenses.lgpl3Plus;
```
The upstream license is 'lgpl3 or later', so we need to set `lgpl3Plus`.

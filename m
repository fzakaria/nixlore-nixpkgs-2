From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.automx2: init at 2022.01
Date: Fri, 15 Sep 2023 23:43:44 +0000
Message-ID: <255353.rc1327867067@nixpkgs.nixlore.dev>
In-Reply-To: <255353.patch.55b15e19908d@nixpkgs.nixlore.dev>
References: <255353@nixpkgs.nixlore.dev> <255353.patch.55b15e19908d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255353#discussion_r1327867067
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/automx2/default.nix b/pkgs/development/python-modules/automx2/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    flask
> +    flask-migrate
> +    ldap3
> +  ];
> +
> +  meta = with lib; {
> +    description = "Email client configuration made easy";
> +    homepage = "https://rseichter.github.io/automx2/";

```suggestion
    homepage = "https://rseichter.github.io/automx2/";
    changelog = "https://github.com/rseichter/automx2/blob/${version}/CHANGELOG"
```
Please add meta.changelog for future updates.

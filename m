From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdkmanager: init at 0.6.5
Date: Sun, 28 May 2023 18:03:51 +0000
Message-ID: <231324.rc1208615001@nixpkgs.nixlore.dev>
In-Reply-To: <231324.patch.998f085ff972@nixpkgs.nixlore.dev>
References: <231324@nixpkgs.nixlore.dev> <231324.patch.998f085ff972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231324#discussion_r1208615001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sdkmanager/default.nix b/pkgs/development/python-modules/sdkmanager/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/sdkmanager \
> +      --suffix PATH : ${lib.makeBinPath [ gnupg ]}
> +  '';
> +
> +  doCheck = false;

```suggestion
  # has no tests
  doCheck = false;
```

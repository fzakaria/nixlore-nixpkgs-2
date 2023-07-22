From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.insightface: init at 0.7.3
Date: Sat, 22 Jul 2023 10:32:31 +0000
Message-ID: <244655.rc1271279577@nixpkgs.nixlore.dev>
In-Reply-To: <244655.patch.3f0083ba39df@nixpkgs.nixlore.dev>
References: <244655@nixpkgs.nixlore.dev> <244655.patch.3f0083ba39df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244655#discussion_r1271279577
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    prettytable
> +  ];
> +
> +  doCheck = false; # Upstream has no tests
> +
> +  meta = with lib; {
> +    description = "State-of-the-art 2D and 3D Face Analysis Project";
> +    homepage = "https://github.com/insightface/insightface";

```suggestion
    homepage = "https://github.com/deepinsight/insightface";
```

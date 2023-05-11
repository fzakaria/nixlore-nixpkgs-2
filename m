From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slskd: init at 0.17.5
Date: Thu, 11 May 2023 14:23:55 +0000
Message-ID: <227059.rc1191250603@nixpkgs.nixlore.dev>
In-Reply-To: <227059.patch.018192cda203@nixpkgs.nixlore.dev>
References: <227059@nixpkgs.nixlore.dev> <227059.patch.018192cda203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227059#discussion_r1191250603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/slskd/default.nix b/pkgs/servers/web-apps/slskd/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "slskd";
> +    repo = "slskd";
> +    rev = version;
> +    sha256 = "sha256-iIM29ZI3M9etbw4yzin+4f4cGHIt5qjIl7uzsTUCBc4=";
> +  };
> +
> +  buildNpmPackage' = buildNpmPackage.override { nodejs = nodejs-18_x; };

```suggestion
  buildNpmPackage' = buildNpmPackage.override { nodejs = nodejs_18; };
```

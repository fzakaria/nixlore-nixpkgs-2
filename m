From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colorized-logs: init at 2.6
Date: Mon, 18 Sep 2023 22:08:51 +0000
Message-ID: <255975.rc1329330087@nixpkgs.nixlore.dev>
In-Reply-To: <255975.patch.73f0733f92da@nixpkgs.nixlore.dev>
References: <255975@nixpkgs.nixlore.dev> <255975.patch.73f0733f92da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255975#discussion_r1329330087
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colorized-logs/package.nix b/pkgs/by-name/co/colorized-logs/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-QiZeIYeIWA3C7wYi2G2EItdW+jLjVrCbIYllur/RtY8=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "kilobyte";
    repo = "colorized-logs";
    rev = "v${version}";
    hash = "sha256-QiZeIYeIWA3C7wYi2G2EItdW+jLjVrCbIYllur/RtY8=";
  };
```

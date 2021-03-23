From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] drone-runner-docker: init at 1.6.3
Date: Tue, 23 Mar 2021 02:05:05 +0000
Message-ID: <117239.rc599194277@nixpkgs.nixlore.dev>
In-Reply-To: <117239.patch.75e0db58fc31@nixpkgs.nixlore.dev>
References: <117239@nixpkgs.nixlore.dev> <117239.patch.75e0db58fc31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117239#discussion_r599194277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/drone-runner-docker/default.nix b/pkgs/development/tools/continuous-integration/drone-runner-docker/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "drone-runners";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-WI3pr0t6EevIBOQwCAI+CY2O8Q7+W/CLDT/5Y0+tduQ=";
> +  };
> +  vendorSha256 = "15lpdliqz129yq5zgzjvndwdxngxa96g0ska4zkny7ycb3vwq0xm";

```suggestion
  };

  vendorSha256 = "15lpdliqz129yq5zgzjvndwdxngxa96g0ska4zkny7ycb3vwq0xm";
```

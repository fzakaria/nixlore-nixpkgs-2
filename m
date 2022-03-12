From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flintlock: init at 0.1.0-alpha.9
Date: Sat, 12 Mar 2022 22:33:58 +0000
Message-ID: <163625.rc825359365@nixpkgs.nixlore.dev>
In-Reply-To: <163625.patch.ea80be6ad247@nixpkgs.nixlore.dev>
References: <163625@nixpkgs.nixlore.dev> <163625.patch.ea80be6ad247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163625#discussion_r825359365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/flintlock/default.nix b/pkgs/applications/virtualization/flintlock/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "flintlock";
> +    rev = "v${version}";
> +    sha256 = "sha256-Xw3g2wh0fPUknSuAKoJL3jxVZS50wSPZ9Wz05zkTVXM=";
> +  };
> +
> +  vendorSha256 = "sha256-EjVlM6AD+O/z6+R5TRBmmRWbrP4C+qyvsnEjwOkDkUE=";
> +
> +  subPackages = ["cmd/flintlock-metrics" "cmd/flintlockd"];

```suggestion
  subPackages = [ "cmd/flintlock-metrics" "cmd/flintlockd" ];
```

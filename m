From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zk: init at 0.7.0
Date: Tue, 26 Oct 2021 14:24:22 +0000
Message-ID: <143020.rc736600626@nixpkgs.nixlore.dev>
In-Reply-To: <143020.patch.40a464926172@nixpkgs.nixlore.dev>
References: <143020@nixpkgs.nixlore.dev> <143020.patch.40a464926172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143020#discussion_r736600626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zk/default.nix b/pkgs/applications/office/zk/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  doCheck = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "mickael-menu";
> +    repo = "zk";
> +    rev = "v${version}";
> +    sha256 = "sha256-C3/V4v8lH4F3S51egEw5d51AI0n5xzBQjwhrI64FEGA=";
> +  };

```suggestion

  src = fetchFromGitHub {
    owner = "mickael-menu";
    repo = "zk";
    rev = "v${version}";
    sha256 = "sha256-C3/V4v8lH4F3S51egEw5d51AI0n5xzBQjwhrI64FEGA=";
  };

  vendorSha256 = "sha256-m7QGv8Vx776TsN7QHXtO+yl3U1D573UMZVyg1B4UeIk=";

  doCheck = false;
```

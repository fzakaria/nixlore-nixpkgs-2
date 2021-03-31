From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3-ratiosplit: init at 0.1.0
Date: Wed, 31 Mar 2021 00:26:59 +0000
Message-ID: <118094.rc604514955@nixpkgs.nixlore.dev>
In-Reply-To: <118094.patch.1e31621d3864@nixpkgs.nixlore.dev>
References: <118094@nixpkgs.nixlore.dev> <118094.patch.1e31621d3864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118094#discussion_r604514955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/i3-ratiosplit.nix b/pkgs/applications/window-managers/i3/i3-ratiosplit.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "i3-ratiosplit";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "333fred";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1j8hnz4kj26qia8xzaka6ahwv1nadad8akfvdx4483w8hrgh9agn";

```suggestion
    sha256 = "0yfmr5zk2c2il9d31yjjbr48sqgcq6hp4a99hl5mjm2ajyhy5bz3";
```

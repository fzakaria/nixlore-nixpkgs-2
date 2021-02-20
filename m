From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krapslog: init at 0.1.2
Date: Sat, 20 Feb 2021 05:03:54 +0000
Message-ID: <113748.rc579596818@nixpkgs.nixlore.dev>
In-Reply-To: <113748.patch.39f824d1d627@nixpkgs.nixlore.dev>
References: <113748@nixpkgs.nixlore.dev> <113748.patch.39f824d1d627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113748#discussion_r579596818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/krapslog/default.nix b/pkgs/tools/misc/krapslog/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "krapslog";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "acj";
> +    repo = "krapslog-rs";
> +    rev = "${version}";

```suggestion
    rev = version;
```

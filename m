From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add trunk-ng, a fork of trunk
Date: Wed, 11 Oct 2023 17:51:06 +0000
Message-ID: <258616.rc1355478340@nixpkgs.nixlore.dev>
In-Reply-To: <258616@nixpkgs.nixlore.dev>
References: <258616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258616#discussion_r1355478340
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/trunk-ng/default.nix b/pkgs/development/tools/trunk-ng/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "trunk-ng";
> +  version = "0.17.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "ctron";
> +    repo = "trunk";
> +    rev = "v${version}";
> +    sha256 = "sha256-ycZIqDBZccPapOK0ZI9Cvq94tRxChrsWX1rhyWh0S2c=";

```suggestion
    hash = "sha256-ycZIqDBZccPapOK0ZI9Cvq94tRxChrsWX1rhyWh0S2c=";
```

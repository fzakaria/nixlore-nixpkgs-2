From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maker-panel: init at 0.12.4
Date: Wed, 04 Aug 2021 20:49:52 +0000
Message-ID: <132699.rc682949653@nixpkgs.nixlore.dev>
In-Reply-To: <132699.patch.df6d1ee32ac2@nixpkgs.nixlore.dev>
References: <132699@nixpkgs.nixlore.dev> <132699.patch.df6d1ee32ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132699#discussion_r682949653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/maker-panel/default.nix b/pkgs/tools/misc/maker-panel/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "maker-panel";
> +  version = "0.12.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "twitchyliquid64";
> +    repo = "maker-panel";
> +    rev = "${version}";

```suggestion
    rev = version;
```

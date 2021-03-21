From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Sun, 21 Mar 2021 03:53:08 +0000
Message-ID: <95831.rc598216119@nixpkgs.nixlore.dev>
In-Reply-To: <95831.r616980302@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.r616980302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r598216119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/server.nix b/pkgs/applications/editors/rstudio/server.nix
> @@ -0,0 +1,145 @@
> [...]
> +    owner = "rstudio";
> +    repo = "rsconnect";
> +    rev = "984745d8";
> +    sha256 = "037z0y32k1gdda192y5qn5hi7wp8wyap44mkjlklrgcqkmlcylb9";
> +  };
> +
> +  preConfigure = with lib.versions;
> +    ''

```suggestion
  preConfigure = with lib.versions; ''
```

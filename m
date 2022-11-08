From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: init at 1.3
Date: Tue, 08 Nov 2022 11:49:47 +0000
Message-ID: <200065.rc1016516490@nixpkgs.nixlore.dev>
In-Reply-To: <200065.patch.451fb3f72113@nixpkgs.nixlore.dev>
References: <200065@nixpkgs.nixlore.dev> <200065.patch.451fb3f72113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200065#discussion_r1016516490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aaxtomp3/default.nix b/pkgs/applications/audio/aaxtomp3/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "krumpetpirate";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-7a9ZVvobWH/gPxa3cFiPL+vlu8h1Dxtcq0trm3HzlQg=";
> +  };
> +
> +  doBuild = false;

```suggestion
  dontBuild = false;
```

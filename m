From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clilol: init at 1.0.4
Date: Thu, 07 Nov 2024 16:35:37 +0000
Message-ID: <240994.rc1832998865@nixpkgs.nixlore.dev>
In-Reply-To: <240994.patch.c97ddafbb279@nixpkgs.nixlore.dev>
References: <240994@nixpkgs.nixlore.dev> <240994.patch.c97ddafbb279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240994#discussion_r1832998865
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/clilol/default.nix b/pkgs/applications/networking/clilol/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "clilol";
> +  version = "1.0.4";
> +
> +  src = fetchgit {
> +    url = "https://git.mcornick.dev/mcornick/clilol.git";
> +    rev = "v${version}";
> +    hash = "sha256-VlL5prd021JrOf33jUdqORk9MxpyRQHNMpqDoSLLYi8=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "mcornick";
    repo = "clilol";
    rev = "v${version}";
    hash = "";
  };
```

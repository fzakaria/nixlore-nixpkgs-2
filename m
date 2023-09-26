From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimblast: init at unstable-2023-09-06
Date: Tue, 26 Sep 2023 23:47:47 +0000
Message-ID: <241197.rc1337883407@nixpkgs.nixlore.dev>
In-Reply-To: <241197.patch.6af7fbb71441@nixpkgs.nixlore.dev>
References: <241197@nixpkgs.nixlore.dev> <241197.patch.6af7fbb71441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241197#discussion_r1337883407
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimblast/package.nix b/pkgs/by-name/gr/grimblast/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "hyprwm";
> +    repo = "contrib";
> +    rev = "5b67181fced4fb06d26afcf9614b35765c576168";
> +    hash = "sha256-W23nMGmDnyBgxO8O/9jcZtiSpa0taMNcRAD1das/ttw=";
> +  };
> +

```suggestion

  strictDeps = true;
```

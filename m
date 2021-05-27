From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts-patcher: init at v2.1.0
Date: Thu, 27 May 2021 03:01:24 +0000
Message-ID: <124042.rc640254343@nixpkgs.nixlore.dev>
In-Reply-To: <124042.patch.62c44350f3ce@nixpkgs.nixlore.dev>
References: <124042@nixpkgs.nixlore.dev> <124042.patch.62c44350f3ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124042#discussion_r640254343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts-patcher/default.nix b/pkgs/data/fonts/nerdfonts-patcher/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  # This repo is approximately 2.2GB in size, and the font patcher isn't available separately
> +  # see this issue: https://github.com/ryanoasis/nerd-fonts/issues/484
> +  # The fork mentioned in the issue could be used, but I don't know how updated it is and will be.
> +  src = fetchFromGitHub {
> +    owner = "ryanoasis";
> +    repo = "nerd-fonts";
> +    rev = version;

```suggestion
    rev = "v${version}";
```

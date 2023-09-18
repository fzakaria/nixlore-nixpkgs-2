From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimix-cursor-theme: init at 2020-02-24
Date: Mon, 18 Sep 2023 21:02:40 +0000
Message-ID: <255963.rc1329276630@nixpkgs.nixlore.dev>
In-Reply-To: <255963.patch.13e6a040c040@nixpkgs.nixlore.dev>
References: <255963@nixpkgs.nixlore.dev> <255963.patch.13e6a040c040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255963#discussion_r1329276630
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/vimix-cursor-theme/default.nix b/pkgs/data/icons/vimix-cursor-theme/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "vimix-cursor-theme";
> +  version = "2020-02-24";
> +
> +  src = fetchFromGitHub {
> +    owner = "vinceliuice";
> +    repo = "Vimix-cursors";
> +    rev = version;
> +    sha256 = "sha256-TfcDer85+UOtDMJVZJQr81dDy4ekjYgEvH1RE1IHMi4=";

```suggestion
    hash = "sha256-TfcDer85+UOtDMJVZJQr81dDy4ekjYgEvH1RE1IHMi4=";
```

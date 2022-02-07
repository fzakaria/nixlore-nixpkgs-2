From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wg-netmanager: init at 0.3.6
Date: Mon, 07 Feb 2022 11:00:12 +0000
Message-ID: <155149.rc800540464@nixpkgs.nixlore.dev>
In-Reply-To: <155149.patch.ab9afe67f143@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev> <155149.patch.ab9afe67f143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149#discussion_r800540464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "gin66";
> +    repo = "wg_netmanager";
> +    rev = "wg_netmanager-v${version}";
> +    sha256 = "AAtSSBz2zGLIEpcEMbe1mfYZikiaYEI+6KeSL5n54PE=";
> +  };
> +
> +  # related to the Cargo.lock file

```suggestion
```

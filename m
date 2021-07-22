From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Avogadro2: init at 1.94.0
Date: Thu, 22 Jul 2021 13:21:25 +0000
Message-ID: <130359.rc674789448@nixpkgs.nixlore.dev>
In-Reply-To: <130359.patch.9504a98c3266@nixpkgs.nixlore.dev>
References: <130359@nixpkgs.nixlore.dev> <130359.patch.9504a98c3266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130359#discussion_r674789448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/avogadro2/default.nix b/pkgs/applications/science/chemistry/avogadro2/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "OpenChemistry";
> +    repo = "avogadroapp";
> +    rev = version;
> +    sha256 = "6RaiX23YUMfTYAuSighcLGGlJtqeydNgi3PWGF77Jp8=";
> +  };
> +
> +  nativeBuildInputs = [ cmake wrapQtAppsHook makeWrapper ];

```suggestion
  nativeBuildInputs = [ cmake wrapQtAppsHook ];
```

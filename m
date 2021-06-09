From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfc9140cdn{lpr,cupswrapper}: init
Date: Wed, 09 Jun 2021 10:37:06 +0000
Message-ID: <125890.rc648179419@nixpkgs.nixlore.dev>
In-Reply-To: <125890.patch.f52c8862c9b1@nixpkgs.nixlore.dev>
References: <125890@nixpkgs.nixlore.dev> <125890.patch.f52c8862c9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125890#discussion_r648179419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfc9140cdnlpr/default.nix b/pkgs/misc/cups/drivers/mfc9140cdnlpr/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    dpkg
> +    makeWrapper
> +  ];
> +
> +  phases = [ "installPhase" ];

```suggestion

  doBuild = false;
```

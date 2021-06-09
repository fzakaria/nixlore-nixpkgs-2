From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfc9140cdn{lpr,cupswrapper}: init
Date: Wed, 09 Jun 2021 10:37:47 +0000
Message-ID: <125890.rc648179847@nixpkgs.nixlore.dev>
In-Reply-To: <125890.patch.76f168a4f100@nixpkgs.nixlore.dev>
References: <125890@nixpkgs.nixlore.dev> <125890.patch.76f168a4f100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125890#discussion_r648179847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfc9140cdncupswrapper/default.nix b/pkgs/misc/cups/drivers/mfc9140cdncupswrapper/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nativeBuildInputs = [
> +    dpkg
> +    makeWrapper
> +  ];
> +
> +  phases = [
> +    "installPhase"
> +  ];

```suggestion
  doBuild = false;
```

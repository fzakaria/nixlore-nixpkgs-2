From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchinfo: init at 1.6.2
Date: Wed, 12 Jan 2022 12:38:33 +0000
Message-ID: <153318.rc783036216@nixpkgs.nixlore.dev>
In-Reply-To: <153318.patch.432c6278446e@nixpkgs.nixlore.dev>
References: <153318@nixpkgs.nixlore.dev> <153318.patch.432c6278446e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153318#discussion_r783036216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchinfo/default.nix b/pkgs/development/python-modules/torchinfo/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = [
> +    pytorch
> +    torchvision
> +  ];
> +
> +  checkInputs = [
> +    pytest

```suggestion
    pytestCheckHook
```

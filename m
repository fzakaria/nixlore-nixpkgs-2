From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ferdium: init at 6.0.0-nightly.40
Date: Thu, 16 Jun 2022 23:09:43 +0000
Message-ID: <173582.rc899632511@nixpkgs.nixlore.dev>
In-Reply-To: <173582.patch.969c75bebd59@nixpkgs.nixlore.dev>
References: <173582@nixpkgs.nixlore.dev> <173582.patch.969c75bebd59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173582#discussion_r899632511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ferdium/default.nix b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  name = "Ferdium";
> +  version = "6.0.0-nightly.40";
> +  src = fetchurl {
> +    url = "https://github.com/ferdium/ferdium-app/releases/download/v6.0.0-nightly.40/ferdium_6.0.0-nightly.40_amd64.deb";
> +    sha256 = "sha256-pDVWVUQRJqFyaMGIhMekNzz8DVq+B8M3fD0JC8+7x2E=";
> +  };
> +  extraBuildInputs = [ xorg.libxshmfence ];
> +  meta = with lib; {

```suggestion
  };

  extraBuildInputs = [ xorg.libxshmfence ];

  meta = with lib; {
```

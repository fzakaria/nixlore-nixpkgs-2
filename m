From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flood-for-transmission: init at 2023-11-17T12-46-13
Date: Wed, 27 Dec 2023 09:57:36 +0000
Message-ID: <241247.rc1436895443@nixpkgs.nixlore.dev>
In-Reply-To: <241247.patch.9f32ad8ff84e@nixpkgs.nixlore.dev>
References: <241247@nixpkgs.nixlore.dev> <241247.patch.9f32ad8ff84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241247#discussion_r1436895443
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/flood-for-transmission/default.nix b/pkgs/applications/networking/p2p/flood-for-transmission/default.nix
> @@ -0,0 +1,37 @@
> +# To use this package, use: `services.transmission.webHome = pkgs.flood-for-transmission};`

Nit:

```suggestion
# To use this package, use: `services.transmission.webHome = pkgs.flood-for-transmission;`
```

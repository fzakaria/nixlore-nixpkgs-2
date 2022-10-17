From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circumflex: init at 2.6
Date: Mon, 17 Oct 2022 13:26:54 +0000
Message-ID: <196149.rc997060549@nixpkgs.nixlore.dev>
In-Reply-To: <196149.patch.fba19d0290ca@nixpkgs.nixlore.dev>
References: <196149@nixpkgs.nixlore.dev> <196149.patch.fba19d0290ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196149#discussion_r997060549
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/circumflex/default.nix b/pkgs/applications/networking/circumflex/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "circumflex";
> +  version = "2.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "bensadeh";
> +    repo = "circumflex";
> +    rev = version;
> +    sha256 = "sha256-pcY2PXiOazKAi8mAAbmftXDae01fcUw/u9JPOHQVclI=";

```suggestion
    hash = "sha256-pcY2PXiOazKAi8mAAbmftXDae01fcUw/u9JPOHQVclI=";
```

if using `vendorHash` can also call this `hash` to be consistent (IIRC)

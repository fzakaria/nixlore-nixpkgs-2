From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwmblocks: init at 1.0
Date: Mon, 19 Apr 2021 00:13:55 +0000
Message-ID: <119836.rc615480601@nixpkgs.nixlore.dev>
In-Reply-To: <119836.patch.f48fe5df44e0@nixpkgs.nixlore.dev>
References: <119836@nixpkgs.nixlore.dev> <119836.patch.f48fe5df44e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119836#discussion_r615480601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dwmblocks/default.nix b/pkgs/applications/misc/dwmblocks/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "torrinfail";
> +    repo = "dwmblocks";
> +    rev = "96cbb453e5373c05372fd4bf3faacfa53e409067";
> +    sha256 = "00lxfxsrvhm60zzqlcwdv7xkqzya69mgpi2mr3ivzbc8s9h8nwqx";
> +  };
> +
> +  nativeBuildInputs = [ libX11 ];

```suggestion
  buildInputs = [ libX11 ];
```

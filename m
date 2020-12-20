From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MediaElch: init at 2.8.2
Date: Sun, 20 Dec 2020 22:36:59 +0000
Message-ID: <107270.rc546446232@nixpkgs.nixlore.dev>
In-Reply-To: <107270.patch.d130a65903b6@nixpkgs.nixlore.dev>
References: <107270@nixpkgs.nixlore.dev> <107270.patch.d130a65903b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107270#discussion_r546446232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mediaelch/default.nix b/pkgs/applications/misc/mediaelch/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "Komet";
> +    repo = "MediaElch";
> +    rev = "v${version}";
> +    sha256 = "0y26vfgrdym461lzmm5x3z5ai9ky09vlk3cy4sq6hwlj7mzcz0k7";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig qmake ];

```suggestion
  nativeBuildInputs = [ pkg-config qmake ];
```

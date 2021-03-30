From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmni{,srv}: init at 2021-03-26
Date: Tue, 30 Mar 2021 12:30:58 +0000
Message-ID: <118056.rc604051535@nixpkgs.nixlore.dev>
In-Reply-To: <118056.patch.4b8f14d9cb35@nixpkgs.nixlore.dev>
References: <118056@nixpkgs.nixlore.dev> <118056.patch.4b8f14d9cb35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118056#discussion_r604051535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/gmni/default.nix b/pkgs/applications/networking/browsers/gmni/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "2021-03-26";
> +  src = fetchFromSourcehut {
> +    owner = "~sircmpwn";
> +    repo = "gmni";
> +    rev = "77b73efbcd3ea7ed9e3e4c0aa19d9247e21d3c87";
> +    sha256 = "1wvnzyv7vyddcd39y6q5aflpnnsdl4k4y5aj5ssb7vgkld0h1b7r";
> +  };
> +  nativeBuildInputs = [ pkg-config ];

```suggestion
  };

  nativeBuildInputs = [ pkg-config ];
```

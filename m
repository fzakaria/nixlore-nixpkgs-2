From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundmodem: init at 0.20
Date: Wed, 06 Jan 2021 12:45:10 +0000
Message-ID: <108570.rc552572731@nixpkgs.nixlore.dev>
In-Reply-To: <108570.patch.5aef5317f9ab@nixpkgs.nixlore.dev>
References: <108570@nixpkgs.nixlore.dev> <108570.patch.5aef5317f9ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108570#discussion_r552572731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/soundmodem/default.nix b/pkgs/applications/radio/soundmodem/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "0.20";
> +
> +  src = fetchurl {
> +    url = "https://archive.org/download/${name}-${version}/${name}-${version}.tar.gz";
> +    sha256 = "156l3wjnh5rcisxb42kcmlf74swf679v4xnj09zy5j74rd4h721z";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
```

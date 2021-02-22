From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Mon, 22 Feb 2021 01:06:41 +0000
Message-ID: <108354.rc579898869@nixpkgs.nixlore.dev>
In-Reply-To: <108354.patch.e3c1b424a4fd@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev> <108354.patch.e3c1b424a4fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#discussion_r579898869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "valhalla";
> +    repo = "valhalla";
> +    rev = version;
> +    sha256 = "0y2d75w0maag5zcv4w0rnprcsn0k2myzhqs1fbgwm60s42kjghf8";
> +  };
> +  nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```

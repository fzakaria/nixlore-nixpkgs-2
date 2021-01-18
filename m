From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boops: init at 1.2.0
Date: Mon, 18 Jan 2021 19:19:00 +0000
Message-ID: <107063.rc559758506@nixpkgs.nixlore.dev>
In-Reply-To: <107063.patch.a82d40508197@nixpkgs.nixlore.dev>
References: <107063@nixpkgs.nixlore.dev> <107063.patch.a82d40508197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107063#discussion_r559758506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/boops/default.nix b/pkgs/applications/audio/boops/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sjaehn";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0mhb0x1rdf1bcqnralg12mdpd7ihzv8ifzp9xv5c2ybcsjx4d9ad";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
```

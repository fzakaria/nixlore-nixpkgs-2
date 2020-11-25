From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udig: init at 2.0.0
Date: Wed, 25 Nov 2020 00:46:37 +0000
Message-ID: <101520.rc530036638@nixpkgs.nixlore.dev>
In-Reply-To: <101520.patch.cade5d7fa549@nixpkgs.nixlore.dev>
References: <101520@nixpkgs.nixlore.dev> <101520.patch.cade5d7fa549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101520#discussion_r530036638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/udig/default.nix b/pkgs/applications/gis/udig/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  linux = stdenv.mkDerivation {
> +    inherit pname version src meta;
> +
> +    nativeBuildInputs = [ unzip makeWrapper ];
> +
> +    installPhase = ''
> +      install -dm755 $out/{bin,opt/udig}

```suggestion
      install -dm755 $out/bin $out/opt/udig
```

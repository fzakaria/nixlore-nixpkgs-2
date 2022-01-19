From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Wed, 19 Jan 2022 13:52:39 +0000
Message-ID: <120479.rc787765282@nixpkgs.nixlore.dev>
In-Reply-To: <120479.r856821587@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.r856821587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r787765282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim-community/default.nix b/pkgs/applications/video/manim-community/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  version = "0.10.0";
> +  disabled = python3.pythonOlder "3.8";
> +
> +  src = python3.pkgs.fetchPypi {
> +    pname = "manim";
> +    inherit version;
> +
> +    sha256 = "9005d35a025cc4f9194dcb210cfeeb7e085aa2dfe195d825c39e0391afea9ade";

```suggestion
    inherit version;
    sha256 = "9005d35a025cc4f9194dcb210cfeeb7e085aa2dfe195d825c39e0391afea9ade";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradience: init at 0.4.1
Date: Sun, 09 Apr 2023 00:26:28 +0000
Message-ID: <219792.rc1161173782@nixpkgs.nixlore.dev>
In-Reply-To: <219792.patch.d8a9138b172f@nixpkgs.nixlore.dev>
References: <219792@nixpkgs.nixlore.dev> <219792.patch.d8a9138b172f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219792#discussion_r1161173782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gradience/default.nix b/pkgs/applications/misc/gradience/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    repo = "Gradience";
> +    rev = version;
> +    sha256 = "sha256-xR3wPU0ax9U4995GckC8UGJqrUErd+jS5z3D/jWCdXQ=";
> +  };
> +
> +  nativeBuildInputs =
> +    [
> +      meson

```suggestion
  nativeBuildInputs = [
    meson
```

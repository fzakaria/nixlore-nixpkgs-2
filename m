From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdevil: init at 1.1.1
Date: Mon, 08 Mar 2021 18:16:14 +0000
Message-ID: <115423.rc589642986@nixpkgs.nixlore.dev>
In-Reply-To: <115423.patch.0360512a00f1@nixpkgs.nixlore.dev>
References: <115423@nixpkgs.nixlore.dev> <115423.patch.0360512a00f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115423#discussion_r589642986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpdevil/default.nix b/pkgs/applications/audio/mpdevil/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "SoongNoonien";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0l7mqv7ys05al2hds4icb32hf14fqi3n7b0f5v1yx54cbl9cqfap";
> +  };
> +
> +  nativeBuildInputs = [
> +    gobject-introspection gtk3 intltool wrapGAppsHook

```suggestion
    gobject-introspection gtk3 intltool wrapGAppsHook glib.dev
```

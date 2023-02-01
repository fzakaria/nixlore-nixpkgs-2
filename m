From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-client: init at 3.1.0
Date: Wed, 01 Feb 2023 00:32:30 +0000
Message-ID: <210180.rc1092627783@nixpkgs.nixlore.dev>
In-Reply-To: <210180.patch.a0577faf056d@nixpkgs.nixlore.dev>
References: <210180@nixpkgs.nixlore.dev> <210180.patch.a0577faf056d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210180#discussion_r1092627783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eduvpn-client/default.nix b/pkgs/development/python-modules/eduvpn-client/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  };
> +
> +  dontWrapGApps = true;
> +
> +  nativeBuildInputs = [
> +    gdk-pixbuf
> +    gobject-introspection
> +    pytest-runner

```suggestion
```
does nothing inside of nix, please patch the dependency out

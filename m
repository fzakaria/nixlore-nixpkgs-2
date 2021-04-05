From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:49:58 +0000
Message-ID: <108366.rc607378445@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.10ee05ba3eaf@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.10ee05ba3eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607378445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/accountsservice/0.6.42.nix b/pkgs/development/libraries/accountsservice/0.6.42.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  buildInputs = [ glib gobject-introspection polkit systemd ];
> +
> +  configureFlags = [
> +    "--with-systemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
> +    "--localstatedir=/var"
> +  ];
> +  prePatch = ''

```suggestion
  ];
  
  postPatch = ''
```

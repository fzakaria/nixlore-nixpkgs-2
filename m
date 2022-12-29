From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raider: init at 1.3.1
Date: Thu, 29 Dec 2022 00:46:21 +0000
Message-ID: <208136.rc1058672200@nixpkgs.nixlore.dev>
In-Reply-To: <208136.patch.2e20851982d6@nixpkgs.nixlore.dev>
References: <208136@nixpkgs.nixlore.dev> <208136.patch.2e20851982d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208136#discussion_r1058672200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/raider/default.nix b/pkgs/applications/misc/raider/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  buildInputs = [
> +    gtk4
> +    libadwaita
> +  ];
> +
> +  postInstall = ''
> +    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas

```suggestion
    glib-compile-schemas $out/share/glib-2.0/schemas
```
please rely on nativeBuildInputs

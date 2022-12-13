From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citations: init at 0.5.1
Date: Tue, 13 Dec 2022 16:56:56 +0000
Message-ID: <202605.rc1047443427@nixpkgs.nixlore.dev>
In-Reply-To: <202605.patch.9cea14567fc6@nixpkgs.nixlore.dev>
References: <202605@nixpkgs.nixlore.dev> <202605.patch.9cea14567fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202605#discussion_r1047443427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/citations/default.nix b/pkgs/applications/misc/citations/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  buildInputs = [
> +    glib
> +    gtk4
> +    gtksourceview5
> +    libadwaita
> +    poppler
> +  ]
> +  ++ lib.optional stdenv.isDarwin [

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
```

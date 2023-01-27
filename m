From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init phetch
Date: Fri, 27 Jan 2023 00:24:14 +0000
Message-ID: <191715.rc1088470675@nixpkgs.nixlore.dev>
In-Reply-To: <191715.patch.070069676ea1@nixpkgs.nixlore.dev>
References: <191715@nixpkgs.nixlore.dev> <191715.patch.070069676ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191715#discussion_r1088470675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gopher/phetch/default.nix b/pkgs/applications/networking/gopher/phetch/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      - Save your favorite Gopher sites with bookmarks
> +      - Opt-in history tracking
> +      - Secure Gopher support (TLS)
> +      - Tor support
> +    '';
> +    changelog = "https://github.com/xvxx/phetch/releases/tag/v${version}";
> +    homepage = "https://github.com/xvxx/phetch";
> +    license = "licenses.mit";

```suggestion
    license = licenses.mit;
```

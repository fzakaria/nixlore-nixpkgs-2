From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinx-autobuild: init at 2020.9.1
Date: Tue, 26 Jan 2021 09:28:34 +0000
Message-ID: <109565.rc564365246@nixpkgs.nixlore.dev>
In-Reply-To: <109565.patch.f11000ea50e2@nixpkgs.nixlore.dev>
References: <109565@nixpkgs.nixlore.dev> <109565.patch.f11000ea50e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109565#discussion_r564365246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-autobuild/default.nix b/pkgs/development/python-modules/sphinx-autobuild/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = with lib; {
> +    description = "Rebuild Sphinx documentation on changes, with live-reload in the browser";
> +    homepage = "https://github.com/executablebooks/sphinx-autobuild";
> +    license = with licenses; [ mit ];
> +  };
> +
> +  maintainer = with maintainers; [holgerpeters];
> +}

```suggestion
    license = with licenses; [ mit ];
    maintainer = with maintainers; [holgerpeters];
  };
}
```

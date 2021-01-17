From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinx-autobuild: init at 2020.9.1
Date: Sun, 17 Jan 2021 08:25:01 +0000
Message-ID: <109565.rc559096350@nixpkgs.nixlore.dev>
In-Reply-To: <109565.patch.f11000ea50e2@nixpkgs.nixlore.dev>
References: <109565@nixpkgs.nixlore.dev> <109565.patch.f11000ea50e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109565#discussion_r559096350
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-autobuild/default.nix b/pkgs/development/python-modules/sphinx-autobuild/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  # No tests included.
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ sphinx  livereload ];
> +
> +  meta = with lib; {
> +    description = "Rebuild Sphinx documentation on changes, with live-reload in the browser.";

```suggestion
    description = "Rebuild Sphinx documentation on changes, with live-reload in the browser";
```

See https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes

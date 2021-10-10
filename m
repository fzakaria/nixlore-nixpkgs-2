From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soco-cli: init at 0.4.21
Date: Sun, 10 Oct 2021 10:24:02 +0000
Message-ID: <139649.rc725615472@nixpkgs.nixlore.dev>
In-Reply-To: <139649.patch.30cd9597bb4f@nixpkgs.nixlore.dev>
References: <139649@nixpkgs.nixlore.dev> <139649.patch.30cd9597bb4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139649#discussion_r725615472
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rangehttpserver/default.nix b/pkgs/development/python-modules/rangehttpserver/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  # Tests never complete.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "SimpleHTTPServer with support for Range requests";
> +    homepage = "https://github.com/danvk/RangeHTTPServer";
> +    license = lib.licenses.asl20;

```suggestion
    license = licenses.asl20;
```

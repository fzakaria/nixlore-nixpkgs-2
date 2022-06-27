From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binserve: init at 0.2.0
Date: Mon, 27 Jun 2022 21:32:29 +0000
Message-ID: <179364.rc907815624@nixpkgs.nixlore.dev>
In-Reply-To: <179364.patch.96034903256e@nixpkgs.nixlore.dev>
References: <179364@nixpkgs.nixlore.dev> <179364.patch.96034903256e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179364#discussion_r907815624
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/binserve/default.nix b/pkgs/servers/binserve/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  postPatch = "cp ${./Cargo.lock} Cargo.lock";
> +
> +  meta = with lib; {
> +    description = "A fast production-ready static web server";
> +    homepage = "https://github.com/mufeedvh/binserve";
> +    longDescription = "A fast production-ready static web server with TLS
> +    (HTTPS), routing, hot reloading, caching, templating, and security in a
> +    single-binary you can set up with zero code";

```suggestion
    longDescription = ''
      A fast production-ready static web server with TLS
      (HTTPS), routing, hot reloading, caching, templating, and security in a
      single-binary you can set up with zero code
    '';
```

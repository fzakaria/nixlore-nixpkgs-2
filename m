From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add systemd chapter
Date: Thu, 16 Dec 2021 10:53:42 +0000
Message-ID: <142282.rc770429716@nixpkgs.nixlore.dev>
In-Reply-To: <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev> <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282#discussion_r770429716
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/systemd-environment-and-secrets.section.md b/nixos/doc/manual/development/systemd-environment-and-secrets.section.md
> @@ -0,0 +1,32 @@
> [...]
> +```
> +LoadCredential = "jwt_secret:${cfg.jwtSecretPath}";
> +```
> +Inside your application, the jwt secret will be available under `$CREDENTIALS_DIRECTORY/jwt_secret` environment variable.
> +
> +Note that this requires your application to read secrets from a file.
> +
> +If your service can only read secrets through environment variables, the best alternative is to ask the end user to pass an `environmentFile` containing the secrets.

Would be nice to document how that's done or link to an example

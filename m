From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Mon, 30 Aug 2021 11:24:41 +0000
Message-ID: <136095.rc698404770@nixpkgs.nixlore.dev>
In-Reply-To: <136095.patch.edfd0b67c38b@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev> <136095.patch.edfd0b67c38b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#discussion_r698404770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lite-xl/default.nix b/pkgs/applications/editors/lite-xl/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  buildInputs = [
> +    lua5_2
> +    pcre2
> +    SDL2
> +    freetype
> +    agg
> +    reproc
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
```

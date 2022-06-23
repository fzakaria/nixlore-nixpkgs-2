From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hollywood: init at 1.22
Date: Thu, 23 Jun 2022 01:55:02 +0000
Message-ID: <178252.rc904449562@nixpkgs.nixlore.dev>
In-Reply-To: <178252.patch.2d66c91a51b6@nixpkgs.nixlore.dev>
References: <178252@nixpkgs.nixlore.dev> <178252.patch.2d66c91a51b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178252#discussion_r904449562
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hollywood/default.nix b/pkgs/applications/misc/hollywood/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    rm lib/hollywood/speedometer
> +    rm bin/wallstreet
> +    rm -r lib/wallstreet
> +  '';
> +
> +  dontBuild = true;
> +
> +  installPhase = let pathDeps = [

`let` should start the line.

```suggestion
  installPhase =
    let pathDeps = [
```

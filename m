From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Mon, 10 Jan 2022 19:47:26 +0000
Message-ID: <99330.rc781500013@nixpkgs.nixlore.dev>
In-Reply-To: <99330.patch.0202ad1ef92e@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.patch.0202ad1ef92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r781500013
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    url = "https://download.eclipse.org/jdtls/milestones/${version}/jdt-language-server-${version}-${timestamp}.tar.gz";
> +    sha256 = "02acc7zrn3mw39w747km8g3q6y60sg7174l0c0rsbn624zhjqjpx";
> +  };
> +
> +  sourceRoot = ".";
> +
> +  buildInputs = [
> +    jdk15

```suggestion
    jdk
```

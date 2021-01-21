From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfrog-cli: init at 1.43.2
Date: Thu, 21 Jan 2021 14:22:23 +0000
Message-ID: <110339.rc561918010@nixpkgs.nixlore.dev>
In-Reply-To: <110339.patch.23d72b12a450@nixpkgs.nixlore.dev>
References: <110339@nixpkgs.nixlore.dev> <110339.patch.23d72b12a450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110339#discussion_r561918010
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/jfrog-cli/default.nix b/pkgs/development/tools/misc/jfrog-cli/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/bin/jfrog-cli $out/bin/jfrog
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "JFrog CLI is a client that provides a simple interface that automates access to the JFrog products.";

Omit the period at the end of descriptions: https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes

```suggestion
      "A client that provides a simple interface that automates access to the JFrog products";
```

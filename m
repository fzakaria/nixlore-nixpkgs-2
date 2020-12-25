From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: 14.0.2 -> 15.0.1
Date: Fri, 25 Dec 2020 16:10:36 +0000
Message-ID: <107547.rc548888761@nixpkgs.nixlore.dev>
In-Reply-To: <107547.patch.13e3d2bc4bce@nixpkgs.nixlore.dev>
References: <107547@nixpkgs.nixlore.dev> <107547.patch.13e3d2bc4bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107547#discussion_r548888761
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/15.nix b/pkgs/development/compilers/openjdk/openjfx/15.nix
> @@ -64,8 +64,10 @@ let
> [...]
>      # Downloaded AWT jars differ by platform.
>      outputHash = {
> -      x86_64-linux = "077zss95iq6iskx7ghz1c57ymydpzj0wm7r1pkznw99l9xwvdmqi";
> -      i686-linux = "03gglr2sh77cyg16qw9g45ji33dg7i93s5s30hz3mh420g112qa0";
> +      x86_64-linux = "0hmyr5nnjgwyw3fcwqf0crqg9lny27jfirycg3xmkzbcrwqd6qkw";
> +      # The build-time dependencies don't currently build for i686, so no
> +      # reason to fetch this one correctly either...
> +      i686-linux = "0000000000000000000000000000000000000000000000000000";

Hash:

```suggestion
      i686-linux = "0000000000000000000000000000000000000000000000000000";
```

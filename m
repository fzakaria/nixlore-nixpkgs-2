From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Fri, 29 Oct 2021 13:14:56 +0000
Message-ID: <142825.rc739222912@nixpkgs.nixlore.dev>
In-Reply-To: <142825.patch.10c5a4cca54d@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.patch.10c5a4cca54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r739222912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/dhall/buildDhallUrl/default.nix b/pkgs/test/dhall/buildDhallUrl/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +#
> +# TODO: It would be nice to extend this test to make sure that the resulting
> +# Nix Dhall package is has the expected contents.
> +
> +dhallPackages.buildDhallUrl {
> +  url = "https://raw.githubusercontent.com/cdepillabout/example-dhall-nix/e6a675c72ecd4dd23d254a02aea8181fe875747f/mydhallfile.dhall";
> +  hash = "sha256-434x+QjHRzuprBdw0h6wmwB1Zj6yZqQb533me8XdO4c=";
> +  dhall-hash = "sha256:e37e31f908c7473ba9ac1770d21eb09b0075663eb266a41be77de67bc5dd3b87";

```suggestion
  dhall-sha256 = "e37e31f908c7473ba9ac1770d21eb09b0075663eb266a41be77de67bc5dd3b87";
```

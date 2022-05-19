From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Thu, 19 May 2022 09:20:42 +0000
Message-ID: <153481.rc876824279@nixpkgs.nixlore.dev>
In-Reply-To: <153481.patch.0f63bd3ba84c@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev> <153481.patch.0f63bd3ba84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#discussion_r876824279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bird-lg/default.nix b/pkgs/servers/bird-lg/default.nix
> @@ -0,0 +1,43 @@
> +{ buildGoModule, fetchFromGitHub, lib, symlinkJoin }:
> +let
> +  generic = { modRoot, vendorSha256 }:
> +    buildGoModule rec {
> +      pname = "bird-lg-${modRoot}";
> +      version = "2022-05-08";

```suggestion
      version = "unstable-2022-05-08";
```

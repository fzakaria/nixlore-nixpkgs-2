From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeak: 4.10.2.2614 -> 5.3-19459
Date: Tue, 10 Aug 2021 14:29:10 +0000
Message-ID: <133310.rc686075661@nixpkgs.nixlore.dev>
In-Reply-To: <133310.patch.cd738002023b@nixpkgs.nixlore.dev>
References: <133310@nixpkgs.nixlore.dev> <133310.patch.cd738002023b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133310#discussion_r686075661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
> @@ -1,33 +1,195 @@
> [...]
> +  squeakVersionMinor = elemAt squeakVersionBaseSplit 1;
> +
> +  squeakImageVersion = nullableOr args.squeakImageVersion or null (elemAt squeakVersionSplit 2);
> +
> +  squeakSourcesVersion = nullableOr args.squeakSourcesVersion or null "50";
> +
> +  squeakVmVersion = nullableOr args.squeakVmVersion or null
> +    "5.0-202003021730";

```suggestion
  squeakVmVersion = nullableOr args.squeakVmVersion or null "5.0-202003021730";
```
